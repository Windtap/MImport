export ARCHS ?= arm64 arm64e
export TARGET ?= iphone:clang:17.5:15.0
export THEOS_PACKAGE_SCHEME ?= rootless

SUBPROJECTS += mimporthook
# MImportKit is intentionally NOT built on iOS 17: its filter (com.apple.UIKit)
# injects into every app and hooks private UIKit share-sheet classes that
# changed in iOS 17, which crashed unrelated apps (e.g. YouTube).
# SUBPROJECTS += mimportkit
SUBPROJECTS += mimportsb
SUBPROJECTS += mimportsettings
SUBPROJECTS += mimportplugin

include $(THEOS)/makefiles/common.mk
include $(THEOS_MAKE_PATH)/aggregate.mk