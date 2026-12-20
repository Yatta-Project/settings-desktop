using Gtk;
using Adw;
using Poisk.Core;

public class PantheonShell.Poisk : Switchboard.SettingsPage {
    public Poisk () {
        Object (
            title: _("Search"),
            icon: new ThemedIcon ("preferences-system-search"),
            show_end_title_buttons: true
        );
    }

    construct {
        child = new global::Poisk.UI.SettingsView ();
    }
}
