# Copyright (c) 2026 Majaahh
# SPDX-License-Identifier: GPL-3.0-or-later

# Debloat list for Galaxy A33 5G (a33x)

# Overlays
SYSTEM_DEBLOAT+="
system/app/WifiRROverlayAppLls
system/app/WifiRROverlayAppWifiLock
"
PRODUCT_DEBLOAT+="
overlay/SoftapOverlayQC
"

# mAFPC
SYSTEM_DEBLOAT+="
system/bin/mafpc_write
"

# DevGPUDriver
SYSTEM_DEBLOAT+="
system/priv-app/DevGPUDriver-EX2200
"

# GameDriver
SYSTEM_DEBLOAT+="
system/priv-app/GameDriver-EX2200
"
