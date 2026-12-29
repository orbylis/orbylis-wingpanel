/*
 * SPDX-License-Identifier: GPL-3.0-or-later
 * Client bindings for orbylis-desktop-shell-v1 (version 2), downstream only.
 */

namespace OrbylisDesktop {
    [CCode (cheader_filename = "orbylis-desktop-shell-v1-client-protocol.h", cname = "struct orbylis_desktop_shell_v1", cprefix = "orbylis_desktop_shell_v1_", free_function = "orbylis_desktop_shell_v1_destroy")]
    public class Shell : Wl.Proxy {
        [CCode (cheader_filename = "orbylis-desktop-shell-v1-client-protocol.h", cname = "orbylis_desktop_shell_v1_interface")]
        public static Wl.Interface iface;
        public void set_launcher_key (uint32 enabled);
        public SurfaceExtras get_surface_extras (Wl.Surface surface);
    }

    [CCode (cheader_filename = "orbylis-desktop-shell-v1-client-protocol.h", cname = "enum orbylis_surface_extras_v1_hide_mode", cprefix = "ORBYLIS_SURFACE_EXTRAS_V1_HIDE_MODE_", has_type_id = false)]
    public enum HideMode {
        NEVER,
        MAXIMIZED_FOCUS_WINDOW,
        OVERLAPPING_FOCUS_WINDOW,
        OVERLAPPING_WINDOW,
        ALWAYS
    }

    [CCode (cheader_filename = "orbylis-desktop-shell-v1-client-protocol.h", cname = "struct orbylis_surface_extras_v1", cprefix = "orbylis_surface_extras_v1_", free_function = "orbylis_surface_extras_v1_destroy")]
    public class SurfaceExtras : Wl.Proxy {
        public void set_hide_mode (HideMode hide_mode);
        public void request_visible_in_multitasking_view ();
        public void set_content_insets (uint left, uint right, uint top, uint bottom);
        public void make_desktop ();
        public void add_blur (uint left, uint right, uint top, uint bottom, uint clip_radius);
        public void remove_blur ();
    }

    [CCode (cheader_filename = "orbylis-desktop-shell-v1-client-protocol.h", cname = "struct orbylis_panel_attach_v1", cprefix = "orbylis_panel_attach_v1_", free_function = "orbylis_panel_attach_v1_destroy")]
    public class PanelAttach : Wl.Proxy {
        [CCode (cheader_filename = "orbylis-desktop-shell-v1-client-protocol.h", cname = "orbylis_panel_attach_v1_interface")]
        public static Wl.Interface iface;
        public void attach (Wl.Surface surface);
    }
}
