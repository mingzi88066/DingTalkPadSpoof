TARGET = iphone:clang:latest:15.0
ARCHS = arm64 arm64e
THEOS_PACKAGE_SCHEME = rootless

INSTALL_TARGET_PROCESSES = DingTalk

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = DingTalkPadSpoof

DingTalkPadSpoof_FILES = Tweak.x
DingTalkPadSpoof_CFLAGS = -fobjc-arc -Wno-unused-function -Wno-deprecated-declarations
DingTalkPadSpoof_FRAMEWORKS = Foundation UIKit
DingTalkPadSpoof_LIBRARIES = substrate

include $(THEOS_MAKE_PATH)/tweak.mk
