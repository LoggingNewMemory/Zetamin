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

# ------------------------------------------------------------------------------
# 1. SurfaceFlinger Safe Pipeline & Scheduling
# ------------------------------------------------------------------------------
resetprop debug.sf.set_binder_thread_rt 1
resetprop debug.sf.use_frame_rate_priority 1
resetprop debug.sf.enable_adpf_cpu_hint true
resetprop ro.sf.disable_triple_buffer 0
resetprop ro.surface_flinger.use_context_priority true
resetprop ro.surface_flinger.support_kernel_idle_timer false
resetprop ro.surface_flinger.set_touch_timer_ms 180
resetprop ro.surface_flinger.set_idle_timer_ms 180

# ------------------------------------------------------------------------------
# 2. SurfaceFlinger Shader Cache & HWUI Composition Tweaks
# ------------------------------------------------------------------------------
resetprop debug.sf.prime_shader_cache.solid_layers true
resetprop debug.sf.prime_shader_cache.image_layers true
resetprop debug.sf.prime_shader_cache.shadow_layers true
resetprop debug.sf.disable_client_composition_cache 0
resetprop debug.hwui.skia_atrace_enabled false
resetprop debug.hwui.use_buffer_age true
resetprop debug.hwui.use_partial_updates true

# ------------------------------------------------------------------------------
# 3. Frame Rate Enforcement & Game Refresh Rate Overrides
# ------------------------------------------------------------------------------
resetprop debug.graphics.game_default_frame_rate.disabled true
resetprop sys.surfaceflinger.idle_reduce_framerate_enable no
resetprop ro.surface_flinger.enable_frame_rate_override false
resetprop ro.surface_flinger.use_content_detection_for_refresh_rate false

# Xiaomi / POCO / Redmi (MIUI / HyperOS) PRIORITY_MIUI_REFRESH_RATE 60Hz lock bypass
if [ -n "$(getprop ro.miui.ui.version.name)" ] || \
   getprop ro.product.brand | grep -qiE 'xiaomi|poco|redmi' || \
   getprop ro.product.manufacturer | grep -qiE 'xiaomi|poco|redmi'; then
    resetprop ro.vendor.fps.switch.default false
    resetprop ro.vendor.fps.switch.thermal false
    resetprop ro.vendor.dfps.enable false
    resetprop ro.vendor.smart_dfps.enable false
    resetprop ro.vendor.display.touch.idle.enable false
    resetprop -n persist.sys.smartpower.display.enable false
    resetprop -n persist.sys.smartpower.display_camera_fps_enable false
    resetprop -n persist.vendor.disable_idle_fps true
    resetprop -n persist.vendor.dfps.level 0
    resetprop -n persist.vendor.power.dfps.level 0
    resetprop vendor.display.enable_dpps_dynamic_fps 0
    resetprop vendor.display.enable_optimal_refresh_rate 0
    resetprop vendor.display.enable_allow_idle_fallback 0
    resetprop vendor.display.enable_idle_content_fps_hint 0
fi

# ------------------------------------------------------------------------------
# 4. Touch Responsiveness
# ------------------------------------------------------------------------------
resetprop ro.max.fling_velocity 10000

# ------------------------------------------------------------------------------
# 5. Signature Identification
# ------------------------------------------------------------------------------
resetprop vestia.zeta.is Cat
