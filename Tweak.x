//
//  Tweak.x
//  DingTalkPadSpoof
//
//  让钉钉把当前设备识别成 iPad（平板），从而实现「手机 + 平板」双端同时在线。
//  原理：钉钉登录/心跳时会上报设备型号与设备类别（手机 / 平板 / 电脑），
//        这里把这些上报口径统一改成 iPad，服务端就会按平板端处理。
//
//  说明：只对钉钉进程生效（见 DingTalkPadSpoof.plist 的 Bundle 过滤），
//        不影响系统里其它 App。
//

#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import <sys/utsname.h>
#import <sys/sysctl.h>
#import <string.h>
#import <stdbool.h>
#import <stdlib.h>
#import <errno.h>
#import <dlfcn.h>
#import <substrate.h>

#pragma mark - 配置

static NSString *const kPrefDomain = @"com.mingzi.dingtalkpad";
static NSString *const kDefaultModel = @"iPad13,4";   // iPad Pro 11-inch (M1, Wi-Fi)，可按需改
static NSString *const kModelName = @"iPad";

static NSString *gModel = nil;      // 上报的机型标识，例如 iPad13,4
static BOOL gSpoofModel = YES;      // 是否伪装机型
static BOOL gSpoofIdiom = YES;      // 是否伪装 UIUserInterfaceIdiom = Pad
static BOOL gSpoofGestalt = YES;    // 是否伪装 MobileGestalt 答案

static BOOL DTPrefBool(NSString *key, BOOL fallback) {
    CFPropertyListRef v = CFPreferencesCopyAppValue((__bridge CFStringRef)key,
                                                   (__bridge CFStringRef)kPrefDomain);
    if (!v) return fallback;
    BOOL ret = fallback;
    if (CFGetTypeID(v) == CFBooleanGetTypeID()) {
        ret = CFBooleanGetValue((CFBooleanRef)v);
    } else if (CFGetTypeID(v) == CFNumberGetTypeID()) {
        ret = [(__bridge NSNumber *)v boolValue];
    }
    CFRelease(v);
    return ret;
}

static NSString *DTPrefString(NSString *key, NSString *fallback) {
    CFPropertyListRef v = CFPreferencesCopyAppValue((__bridge CFStringRef)key,
                                                   (__bridge CFStringRef)kPrefDomain);
    if (!v) return fallback;
    NSString *ret = fallback;
    if (CFGetTypeID(v) == CFStringGetTypeID()) {
        NSString *s = (__bridge NSString *)v;
        if (s.length > 0) ret = s;
    }
    CFRelease(v);
    return ret;
}

static void DTLoadConfig(void) {
    gSpoofModel   = DTPrefBool(@"SpoofModel", YES);
    gSpoofIdiom   = DTPrefBool(@"SpoofIdiom", YES);
    gSpoofGestalt = DTPrefBool(@"SpoofGestalt", YES);
    gModel        = DTPrefString(@"ModelIdentifier", kDefaultModel);
}

#pragma mark - C 层钩子（sysctl / uname / MobileGestalt）

static int (*orig_sysctlbyname)(const char *, void *, size_t *, void *, size_t);
static int (*orig_sysctl)(int *, u_int, void *, size_t *, void *, size_t);
static int (*orig_uname)(struct utsname *);
static int32_t (*orig_MGGetSInt32Answer)(CFStringRef, int32_t);
static bool (*orig_MGGetBoolAnswer)(CFStringRef);

// 把字符串写回调用者的缓冲区，语义与 sysctlbyname 保持一致
static int DTWriteString(const char *value, void *oldp, size_t *oldlenp) {
    if (!oldlenp) return 0;
    size_t len = strlen(value) + 1;
    if (!oldp) {
        *oldlenp = len;
        return 0;
    }
    if (*oldlenp < len) {
        *oldlenp = len;
        errno = ENOMEM;
        return -1;
    }
    memcpy(oldp, value, len);
    *oldlenp = len;
    return 0;
}

static BOOL DTIsMachineKey(const char *name) {
    if (!name) return NO;
    return (strcmp(name, "hw.machine") == 0 ||
            strcmp(name, "hw.model") == 0 ||
            strcmp(name, "hw.product") == 0);
}

static int DTHook_sysctlbyname(const char *name, void *oldp, size_t *oldlenp,
                               void *newp, size_t newlen) {
    if (gSpoofModel && gModel.length > 0 && DTIsMachineKey(name)) {
        return DTWriteString(gModel.UTF8String, oldp, oldlenp);
    }
    return orig_sysctlbyname(name, oldp, oldlenp, newp, newlen);
}

static int DTHook_sysctl(int *name, u_int namelen, void *oldp, size_t *oldlenp,
                         void *newp, size_t newlen) {
    if (gSpoofModel && gModel.length > 0 && name && namelen == 2 &&
        name[0] == CTL_HW && (name[1] == HW_MACHINE || name[1] == HW_MODEL)) {
        return DTWriteString(gModel.UTF8String, oldp, oldlenp);
    }
    return orig_sysctl(name, namelen, oldp, oldlenp, newp, newlen);
}

static int DTHook_uname(struct utsname *buf) {
    int ret = orig_uname(buf);
    if (ret == 0 && gSpoofModel && gModel.length > 0) {
        strlcpy(buf->machine, gModel.UTF8String, sizeof(buf->machine));
    }
    return ret;
}

// DeviceClassNumber: 1 = iPhone / 2 = iPod / 3 = iPad
static int32_t DTHook_MGGetSInt32Answer(CFStringRef key, int32_t fallback) {
    if (gSpoofGestalt && key &&
        CFStringCompare(key, CFSTR("DeviceClassNumber"), 0) == kCFCompareEqualTo) {
        return 3;
    }
    return orig_MGGetSInt32Answer ? orig_MGGetSInt32Answer(key, fallback) : fallback;
}

static bool DTHook_MGGetBoolAnswer(CFStringRef key) {
    // 平板不支持蜂窝通话，让这个答案也变成 false，更像 iPad
    if (gSpoofGestalt && key &&
        CFStringCompare(key, CFSTR("DeviceSupportsTelephony"), 0) == kCFCompareEqualTo) {
        return false;
    }
    return orig_MGGetBoolAnswer ? orig_MGGetBoolAnswer(key) : false;
}

static void DTInstallCHooks(void) {
    MSHookFunction((void *)sysctlbyname, (void *)DTHook_sysctlbyname, (void **)&orig_sysctlbyname);
    MSHookFunction((void *)sysctl, (void *)DTHook_sysctl, (void **)&orig_sysctl);
    MSHookFunction((void *)uname, (void *)DTHook_uname, (void **)&orig_uname);

    void *mg = dlopen("/usr/lib/libMobileGestalt.dylib", RTLD_LAZY);
    if (!mg) {
        mg = dlopen("/System/Library/PrivateFrameworks/MobileGestalt.framework/MobileGestalt",
                    RTLD_LAZY);
    }
    if (!mg) return;

    void *sym = dlsym(mg, "MGGetSInt32Answer");
    if (sym) {
        MSHookFunction(sym, (void *)DTHook_MGGetSInt32Answer, (void **)&orig_MGGetSInt32Answer);
    }

    sym = dlsym(mg, "MGGetBoolAnswer");
    if (sym) {
        MSHookFunction(sym, (void *)DTHook_MGGetBoolAnswer, (void **)&orig_MGGetBoolAnswer);
    }
}

#pragma mark - ObjC 层钩子

%hook UIDevice

- (NSString *)model {
    if (gSpoofModel) return kModelName;
    return %orig;
}

- (NSString *)localizedModel {
    if (gSpoofModel) return kModelName;
    return %orig;
}

- (UIUserInterfaceIdiom)userInterfaceIdiom {
    if (gSpoofIdiom) return UIUserInterfaceIdiomPad;
    return %orig;
}

%end

%ctor {
    DTLoadConfig();
    DTInstallCHooks();
    NSLog(@"[DingTalkPadSpoof] loaded | model=%@ spoofModel=%d spoofIdiom=%d spoofGestalt=%d",
          gModel, gSpoofModel, gSpoofIdiom, gSpoofGestalt);
}
