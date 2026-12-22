TWEAK_NAME = MImportKit

$(TWEAK_NAME)_FILES = MImportKit.xm
$(TWEAK_NAME)_FRAMEWORKS = UIKit Foundation CoreFoundation CydiaSubstrate
$(TWEAK_NAME)_PRIVATE_FRAMEWORKS = 
$(TWEAK_NAME)_CFLAGS = -fobjc-arc -Wno-deprecated-declarations
$(TWEAK_NAME)_USE_MODULES = 0
$(TWEAK_NAME)_LDFLAGS = -Wl,-segalign,4000

include ../MImportPaths.mk
$(TWEAK_NAME)_CCFLAGS += $(MIMPORT_CXXFLAGS)

include $(THEOS)/makefiles/common.mk
include $(THEOS_MAKE_PATH)/tweak.mk
