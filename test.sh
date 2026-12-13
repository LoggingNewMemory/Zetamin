#!/system/bin/sh
# ==============================================================================
# Zetamin: All in one Screen Tweaks
# Copyright (C) 2026 Kana Wesley Yamada
#
# This program is free software: you can redistribute it and/or modify
# it under the terms of the GNU General Public License as published by
# the Free Software Foundation, either version 3 of the License, or
# (at your option) any later version.
#
# This program is distributed in the hope that it will be useful,
# but WITHOUT ANY WARRANTY; without even the implied warranty of
# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the
# GNU General Public License for more details.
#
# You should have received a copy of the GNU General Public License
# along with this program. If not, see <https://www.gnu.org/licenses/>.
# ==============================================================================

# Zetamin Tester Script

OUTPUT="results.txt"

echo "====================================" > $OUTPUT
echo "        Zetamin Test Report         " >> $OUTPUT
echo "====================================" >> $OUTPUT
echo "" >> $OUTPUT

echo "[+] Device Information" >> $OUTPUT
echo "Brand: $(getprop ro.product.brand)" >> $OUTPUT
echo "Manufacturer: $(getprop ro.product.manufacturer)" >> $OUTPUT
echo "Model: $(getprop ro.product.model)" >> $OUTPUT
echo "Android Version: $(getprop ro.build.version.release)" >> $OUTPUT
echo "ROM/OS Info:" >> $OUTPUT
getprop | grep -iE "ro.miui.ui.version.name|ro.build.version.oplusrom|ro.vendor.build.fingerprint|ro.build.display.id" >> $OUTPUT
echo "" >> $OUTPUT

echo "[+] Refresh Rate Settings (SYSTEM)" >> $OUTPUT
settings list system | grep -iE "refresh|fps|rate|display" >> $OUTPUT
echo "" >> $OUTPUT

echo "[+] Refresh Rate Settings (GLOBAL)" >> $OUTPUT
settings list global | grep -iE "refresh|fps|rate|display" >> $OUTPUT
echo "" >> $OUTPUT

echo "[+] Refresh Rate Settings (SECURE)" >> $OUTPUT
settings list secure | grep -iE "refresh|fps|rate|display" >> $OUTPUT
echo "" >> $OUTPUT

echo "[+] System Properties (Refresh Rate / FPS)" >> $OUTPUT
getprop | grep -iE "refresh|fps|frame_rate|display" >> $OUTPUT
echo "" >> $OUTPUT

echo "[+] SurfaceFlinger Status & Scheduler" >> $OUTPUT
dumpsys SurfaceFlinger | grep -iE "peak-refresh-rate|refresh-rate|activeMode|renderRate|frameRateOverride|RefreshRateSelector|LayerHistory|desired|policy|category|vote|globallauncher|miui\.home" | head -n 80 >> $OUTPUT
echo "" >> $OUTPUT

echo "[+] Display Modes & Limits" >> $OUTPUT
dumpsys display | grep -iE "supportedModes|mOverrideDisplayInfo|mDefaultPeakRefreshRate" | head -n 10 >> $OUTPUT
echo "" >> $OUTPUT

echo "[+] DisplayModeDirector Votes & Specs" >> $OUTPUT
dumpsys display | grep -iE "DisplayModeDirector|DesiredDisplayModeSpecs|PRIORITY_|mMinRefreshRate|mMaxRefreshRate|mVotesByDisplay|MiuiRefreshRate|RefreshRateMode|powerkeeper" | head -n 100 >> $OUTPUT
echo "" >> $OUTPUT

echo "[+] Window Refresh Rate & Launcher Info" >> $OUTPUT
dumpsys window windows 2>/dev/null | grep -iE "mCurrentFocus|mFocusedApp|preferredRefreshRate|preferredDisplayModeId|globallauncher|miui\.home" | head -n 40 >> $OUTPUT
for pkg in com.mi.android.globallauncher com.miui.home; do
    ver=$(dumpsys package "$pkg" 2>/dev/null | grep -iE "versionName|versionCode" | head -n 2)
    if [ -n "$ver" ]; then
        echo "Package: $pkg" >> $OUTPUT
        echo "$ver" >> $OUTPUT
    fi
done
echo "" >> $OUTPUT

echo "[+] Real FPS Detection Test" >> $OUTPUT
real_fps=$(cmd display dump 2>/dev/null | grep -Eo 'fps=[0-9.]+' | cut -f2 -d= | sort -nr | head -n1 | cut -d . -f 1)
if [ -z "$real_fps" ]; then
    real_fps=$(dumpsys display 2>/dev/null | grep -Eo 'fps=[0-9.]+' | cut -d= -f2 | sort -nr | head -n1 | cut -d . -f 1)
fi
if [ -z "$real_fps" ]; then
    real_fps=$(dumpsys display 2>/dev/null | grep -i 'mDefaultPeak' | grep -Eo '[0-9]{2,3}' | head -n1)
fi
if [ -z "$real_fps" ]; then
    real_fps=$(dumpsys SurfaceFlinger 2>/dev/null | grep -i 'refresh-rate' | grep -Eo '[0-9]{2,3}' | head -n1)
fi
if [ -z "$real_fps" ]; then
    real_fps=$(dumpsys display 2>/dev/null | grep -i 'DisplayDeviceInfo' | grep -Eo 'fps [0-9.]+' | grep -Eo '[0-9]+' | sort -nr | head -n1)
fi
if [ -z "$real_fps" ]; then
    real_fps=$(getprop ro.surface_flinger.max_frame_rate 2>/dev/null)
fi
if [ -z "$real_fps" ]; then
    real_fps=$(getprop ro.vendor.display.max_refresh_rate 2>/dev/null)
fi
if [ -z "$real_fps" ]; then
    real_fps=$(getprop vendor.display.max_refresh_rate 2>/dev/null)
fi
if [ -z "$real_fps" ]; then
    real_fps=$(getprop ro.vendor.display.default_fps 2>/dev/null)
fi
echo "Detected Max FPS: $real_fps" >> $OUTPUT
echo "" >> $OUTPUT

echo "====================================" >> $OUTPUT
echo "            Test Complete           " >> $OUTPUT
echo "====================================" >> $OUTPUT

echo "Done! Send results.txt to the developer."
