ARCHS = arm64
TARGET = iphone:clang:latest:16.0

include $(THEOS)/makefiles/common.mk

APPLICATION_NAME = DMApp

DMApp_FILES = DMApp/main.m DMApp/AppDelegate.m DMApp/DMC2.m
DMApp_FRAMEWORKS = Foundation UIKit CoreLocation AVFoundation
DMApp_CFLAGS = -fobjc-arc -Wno-error -Wno-deprecated-declarations -Wno-unused-variable
DMApp_CODESIGN_FLAGS = -S
DMApp_INFOPLIST = DMApp/Info.plist

include $(THEOS_MAKE_PATH)/application.mk
