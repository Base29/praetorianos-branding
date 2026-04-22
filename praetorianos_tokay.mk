# PraetorianOS — Pixel 9 (tokay)
# Base: GrapheneOS tokay
$(call inherit-product, vendor/google_devices/tokay/tokay.mk)

PRODUCT_BRAND := PraetorianOS
PRODUCT_NAME := praetorianos_tokay
PRODUCT_DEVICE := tokay
PRODUCT_MODEL := PraetorianOS

# Include your overlays
PRODUCT_PACKAGE_OVERLAYS += vendor/praetorianos/overlay

# Optional: Set build props (if you want custom values)
PRODUCT_PROPERTY_OVERRIDES += \
    ro.praetorianos.version=1.0 \
    ro.praetorianos.name=PraetorianOS

PRODUCT_COPY_FILES += \
    vendor/praetorianos/bootanimation/bootanimation.zip:$(TARGET_COPY_OUT_PRODUCT)/media/bootanimation.zip \
    vendor/praetorianos/bootanimation/bootanimation.zip:$(TARGET_COPY_OUT_SYSTEM)/media/bootanimation.zip


# Remove GrapheneOS Info app from the build (module + package name forms)
PRODUCT_PACKAGES := $(filter-out \
    Info \
    GrapheneOSInfo \
    GrapheneOS_Info \
    app_grapheneos_info \
    app.grapheneos.info, \
    $(PRODUCT_PACKAGES))