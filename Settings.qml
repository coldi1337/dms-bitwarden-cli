import "DmsUi"
import QtQuick
import qs.Common
import qs.Services
import qs.Widgets
import qs.Modules.Plugins
import qs.DCommon.Widgets
PluginSettings {
    pluginId: "bitwarden"
    DButton {
        text: Tr.text("Open Bitwarden settings")
        iconName: "settings"
        enabled: PluginService.pluginDaemonInstances["bitwarden"] !== undefined
        onClicked: {
            const vault = PluginService.pluginDaemonInstances["bitwarden"];
            if (vault) { vault.open(); vault.openSettings(); }
        }
    }
}
