/*
 * Copyright (c) 2011-2015 Wingpanel Developers (http://launchpad.net/wingpanel)
 *
 * This program is free software; you can redistribute it and/or
 * modify it under the terms of the GNU General Public
 * License as published by the Free Software Foundation; either
 * version 2 of the License, or (at your option) any later version.
 *
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
 * General Public License for more details.
 *
 * You should have received a copy of the GNU General Public
 * License along with this program; if not, write to the
 * Free Software Foundation, Inc., 51 Franklin Street, Fifth Floor,
 * Boston, MA 02110-1301 USA.
 */

/**
 * The base class of a panel indicator: an item in the panel with an optional popover.
 *
 * An indicator is a module in the panel's indicator folder that exports a get_indicator () function, which is given the
 * module and the {@link Wingpanel.ServerType} and returns the indicator, or null to show none.
 */
public abstract class Wingpanel.Indicator : GLib.Object {
    /**
     * The code_name of the the applications menu indicator.
     */
    public const string APP_LAUNCHER = "app-launcher";
    /**
     * The code_name of the the date and time indicator.
     */
    public const string DATETIME = "datetime";
    /**
     * The code_name of the network indicator.
     */
    public const string NETWORK = "network";
    /**
     * The code_name of the notifications indicator.
     */
    public const string MESSAGES = "messages";
    /**
     * The code_name of the sound indicator.
     */
    public const string SOUND = "sound";
    /**
     * The code_name of the power indicator.
     */
    public const string POWER = "power";
    /**
     * The code_name of the Bluetooth indicator.
     */
    public const string BLUETOOTH = "bluetooth";
    /**
     * The code_name of the keyboard indicator.
     */
    public const string KEYBOARD = "keyboard";
    /**
     * The code_name of the Night Light indicator.
     */
    public const string NIGHT_LIGHT = "nightlight";
    /**
     * The code_name of the quick settings indicator.
     */
    public const string QUICKSETTINGS = "quick-settings";

    /**
     * The unique name representing the indicator.
     * It is also used for the indicator ordering.
     */
    public string code_name { get; construct; }

    /**
     * Defines if the indicator display widget should be shown or not.
     */
    public bool visible { get; set; default = false; }

    /**
     * Returns the display widget that will be displayed in the panel.
     * Middle click and scroll events will be passed to this widget.
     * If get_widget () returns null all EventButton events will be passed.
     *
     * @return a {@link Gtk.Widget} that represents the status.
     */
    public abstract Gtk.Widget get_display_widget ();

    /**
     * Returns the widget that will be displayed in the popover.
     * Return null if no popover should be shown.
     *
     * @return a {@link Gtk.Widget} containing the popover interface.
     */
    public abstract Gtk.Widget? get_widget ();

    /**
     * Called when the indicator popover opened.
     */
    public abstract void opened ();

    /**
     * Called when the indicator popover closed.
     */
    public abstract void closed ();

    /**
     * Request a popover closing.
     */
    public signal void close ();
}
