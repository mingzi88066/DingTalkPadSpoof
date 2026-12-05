# DingTalkPadSpoof

让钉钉（DingTalk）把当前 iPhone 识别成 **iPad（平板）**，从而在服务端按「平板端」处理登录，实现
**手机 + 平板 / 两台手机同时在线**，不再互相踢下线。

> 仅对钉钉进程生效（`DingTalkPadSpoof.plist` 里按 Bundle ID 过滤），系统与其它 App 不受影响。
> 适用于 iOS 15 – iOS 17 的 rootless 越狱环境（Dopamine / palera1n rootless / roothide）。

## 原理

钉钉登录与心跳时会上报设备画像，其中决定「这是手机还是平板」的通常是这几处：

| 检测点 | 原始值 | 本插件返回值 |
| --- | --- | --- |
| `-[UIDevice model]` / `localizedModel` | `iPhone` | `iPad` |
| `-[UIDevice userInterfaceIdiom]` | `Phone` | `Pad` |
| `sysctlbyname("hw.machine")` / `hw.model` | `iPhone15,2` 等 | `iPad13,4` |
| `sysctl(CTL_HW, HW_MACHINE)` | 同上 | `iPad13,4` |
| `uname()->machine` | 同上 | `iPad13,4` |
| `MGGetSInt32Answer("DeviceClassNumber")` | `1`(iPhone) | `3`(iPad) |
| `MGGetBoolAnswer("DeviceSupportsTelephony")` | `true` | `false` |

服务端拿到「iPad + DeviceClassNumber=3」后，就会把这次登录归类为平板端，
从而与手机端并存。

## 安装

1. 下载 Release / Actions 产物里的 `com.mingzi.dingtalkpad_1.0.0_iphoneos-arm64.deb`；
2. 用 Sileo / Zebra / Filza 安装（rootless 包，自动装到 `/var/jb/`）；
3. 完全退出钉钉（上滑杀掉后台），重新打开并登录。

卸载：包管理器里卸载 `DingTalkPadSpoof` 即可，配置残留可删
`/var/mobile/Library/Preferences/com.mingzi.dingtalkpad.plist`。

## 可选配置

配置文件：`/var/mobile/Library/Preferences/com.mingzi.dingtalkpad.plist`

| 键 | 类型 | 默认 | 说明 |
| --- | --- | --- | --- |
| `SpoofModel` | Bool | `true` | 伪装机型字符串与 sysctl 机型标识 |
| `SpoofIdiom` | Bool | `true` | 伪装 `UIUserInterfaceIdiom = Pad`；若发现钉钉界面按 iPad 布局显示错乱，改成 `false` |
| `SpoofGestalt` | Bool | `true` | 伪装 MobileGestalt 的设备类别答案 |
| `ModelIdentifier` | String | `iPad13,4` | 上报的机型标识，可改成 `iPad14,3`、`iPad8,9` 等 |

示例（用 Filza 新建该 plist，或用终端）：

```bash
su mobile -c 'defaults write com.mingzi.dingtalkpad SpoofIdiom -bool NO'
su mobile -c 'defaults write com.mingzi.dingtalkpad ModelIdentifier -string "iPad14,3"'
killall -9 DingTalk
```

## 已知限制

- 钉钉若在服务端做二次校验（如 IP / 设备指纹 / 风控），仍可能限制；本插件只改客户端上报口径。
- 伪装成 iPad 后，个别页面可能走 iPad 布局。界面异常时关掉 `SpoofIdiom`，仅保留机型伪装。
- 越狱环境本身可能被钉钉检测，本插件不做反检测处理。

## 自己编译

```bash
export THEOS=~/theos
make package FINALPACKAGE=1
```

CI：推送到 `main` 分支会自动在 GitHub Actions 上云编译，产物在 Actions 的 Artifacts 里。
