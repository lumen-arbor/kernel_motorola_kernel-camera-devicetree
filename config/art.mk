# Include dev_optional.mk if present (optional for dev branch)
-include $(CAMERA_DEVICETREE_ROOT)/config/dev_optional.mk

ENABLE_CAMERA_CPP_OVERLAY_DEV ?= false

CONFIG_YES=y

ifeq ($(CONFIG_MMI_DEVICE_DTBS),$(CONFIG_YES))
dtbo-$(CONFIG_ARCH_ART)  := art-camera.dtbo \
	art-camera-v2.dtbo
dtbo-$(CONFIG_WUKONG_DTB) += art-camera-sensor-wukong-evb.dtbo

else
dtbo-$(CONFIG_ARCH_ART)   += art-camera.dtbo \
	art-camera-v2.dtbo \
	artl-camera.dtbo \
	arth-camera.dtbo \
	pebble-camera.dtbo

dtbo-$(CONFIG_ARCH_ART)   += art-camera-sensor.dtbo \
	art-camera-sensor-qrd.dtbo  \
	artl-camera-sensor.dtbo     \
	artl-camera-sensor-qrd.dtbo \
	arth-camera-sensor.dtbo     \
	pebble-camera-sensor.dtbo
endif # end of CONFIG_MMI_DEVICE_DTBS

dtbo-$(CONFIG_ARCH_COAST)  += coast-camera.dtbo \
	coast-camera-sensor-mtp.dtbo \
	coast-camera-sensor-cdp.dtbo \
	coast-camera-sensor-qrd.dtbo

ifeq ($(ENABLE_CAMERA_CPP_OVERLAY_DEV),true)
dtbo-$(CONFIG_ARCH_ART) += art-camera-cpp.dtbo \
	pebble-camera-cpp.dtbo
endif
