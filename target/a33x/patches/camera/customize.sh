TARGET_FW_DIR="$FW_DIR/$(echo -n "$TARGET_FIRMWARE" | cut -d "/" -f 1)_$(echo -n "$TARGET_FIRMWARE" | cut -d "/" -f 2)"

ADD_LIB_IF_EXISTS()
{
    local LIB="$1"
    if [ -f "$TARGET_FW_DIR/system/$LIB" ]; then
        ADD_TO_WORK_DIR "$TARGET_FIRMWARE" "system" "$LIB" 0 0 644 "u:object_r:system_lib_file:s0"
    else
        LOG "- Skipping missing $LIB (not in target firmware)"
    fi
}

# Add 360 lite libs
DELETE_FROM_WORK_DIR "system" "system/lib64/libdualcam_portraitlighting_gallery_360.so"
ADD_TO_WORK_DIR "$TARGET_FIRMWARE" "system" "system/lib64/libdualcam_portraitlighting_gallery_360_lite.so" 0 0 644 "u:object_r:system_lib_file:s0"

# Add camera libs
ADD_TO_WORK_DIR "$TARGET_FIRMWARE" "system" "system/lib64/libFacialStickerEngine.arcsoft.so" 0 0 644 "u:object_r:system_lib_file:s0"
ADD_TO_WORK_DIR "$TARGET_FIRMWARE" "system" "system/lib64/libFood.camera.samsung.so" 0 0 644 "u:object_r:system_lib_file:s0"
EVAL "echo \"libFood.camera.samsung.so\" >> \"$WORK_DIR/system/system/etc/public.libraries-camera.samsung.txt\""
ADD_TO_WORK_DIR "$TARGET_FIRMWARE" "system" "system/lib64/libFoodDetector.camera.samsung.so" 0 0 644 "u:object_r:system_lib_file:s0"
EVAL "echo \"libFoodDetector.camera.samsung.so\" >> \"$WORK_DIR/system/system/etc/public.libraries-camera.samsung.txt\""
ADD_TO_WORK_DIR "$TARGET_FIRMWARE" "system" "system/lib64/libfacialrestoration.arcsoft.so" 0 0 644 "u:object_r:system_lib_file:s0"
ADD_TO_WORK_DIR "$TARGET_FIRMWARE" "system" "system/lib64/libhigh_dynamic_range.arcsoft.so" 0 0 644 "u:object_r:system_lib_file:s0"
ADD_TO_WORK_DIR "$TARGET_FIRMWARE" "system" "system/lib64/libhumantracking.arcsoft.so" 0 0 644 "u:object_r:system_lib_file:s0"
ADD_LIB_IF_EXISTS "system/lib64/libimage_enhancement.arcsoft.so"
ADD_LIB_IF_EXISTS "system/lib64/liblow_light_hdr.arcsoft.so"
ADD_LIB_IF_EXISTS "system/lib64/libsecimaging_pdk.camera.samsung.so"

# Add EDEN libs (only replace ENN if target firmware provides EDEN)
if [ -f "$TARGET_FW_DIR/system/system/lib64/libeden_wrapper_system.so" ]; then
    DELETE_FROM_WORK_DIR "system" "system/lib64/libenn_wrapper_system.so"
    ADD_TO_WORK_DIR "$TARGET_FIRMWARE" "system" "system/lib64/libeden_wrapper_system.so" 0 0 644 "u:object_r:system_lib_file:s0"
else
    LOG "- Skipping EDEN swap (libeden_wrapper_system.so not in target firmware)"
fi
ADD_LIB_IF_EXISTS "system/lib64/libsnap_aidl.snap.samsung.so"

unset -f ADD_LIB_IF_EXISTS
unset TARGET_FW_DIR
