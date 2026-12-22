BUNDLE_NAME = MImport

$(BUNDLE_NAME)_FILES = MImportController.mm
$(BUNDLE_NAME)_INSTALL_PATH = /Library/PreferenceBundles
$(BUNDLE_NAME)_FRAMEWORKS = UIKit QuartzCore CoreGraphics MessageUI Social Twitter
$(BUNDLE_NAME)_PRIVATE_FRAMEWORKS = Preferences
$(BUNDLE_NAME)_CFLAGS = -fobjc-arc -Wno-deprecated-declarations
$(BUNDLE_NAME)_USE_MODULES = 0
$(BUNDLE_NAME)_LDFLAGS = -Wl,-segalign,4000

include ../MImportPaths.mk
$(BUNDLE_NAME)_CFLAGS += $(MIMPORT_PATH_CFLAGS)
$(BUNDLE_NAME)_CCFLAGS += $(MIMPORT_CXXFLAGS)
$(BUNDLE_NAME)_LDFLAGS += $(MIMPORT_PATH_LDFLAGS)

include $(THEOS)/makefiles/common.mk
include $(THEOS_MAKE_PATH)/bundle.mk