/*
 * SPDX-License-Identifier: GPL-2.0-or-later
 * SPDX-FileCopyrightText: 2026 Orbylis Desktop
 */

/** Whether the desktop theme paints the panel itself: Tokyo does, where the others leave it to what is behind it. */
public class Wingpanel.Services.ThemeWatcher : Object {
    private const string SCHEMA = "org.orbylis.settings-daemon.interface";

    public signal void changed ();

    public bool solid { get; private set; default = false; }

    private Settings? settings = null;

    construct {
        // A desktop without Orbylis' settings daemon has no theme
        var schema = SettingsSchemaSource.get_default ().lookup (SCHEMA, true);
        if (schema == null || !schema.has_key ("theme")) {
            return;
        }

        settings = new Settings (SCHEMA);
        solid = settings.get_string ("theme") == "tokyo";
        settings.changed["theme"].connect (() => {
            var wanted = settings.get_string ("theme") == "tokyo";
            if (wanted != solid) {
                solid = wanted;
                changed ();
            }
        });
    }
}
