export ARCHS ?= arm64 arm64e
export TARGET ?= iphone:clang:17.5:15.0
export THEOS_PACKAGE_SCHEME ?= rootless

SUBPROJECTS += mimporthook
SUBPROJECTS += mimportkit
SUBPROJECTS += mimportsb
SUBPROJECTS += mimportsettings
SUBPROJECTS += mimportplugin

include $(THEOS)/makefiles/common.mk
include $(THEOS_MAKE_PATH)/aggregate.mk