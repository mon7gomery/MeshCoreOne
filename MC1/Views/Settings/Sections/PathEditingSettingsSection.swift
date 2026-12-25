import MC1Services
import SwiftUI

struct PathEditingSettingsSection: View {
  @Environment(\.appTheme) private var theme
  @AppStorage(AppStorageKey.allowUnknownHops.rawValue)
  private var allowUnknownHops = AppStorageKey.defaultAllowUnknownHops

  var body: some View {
    Section {
      Toggle(L10n.Settings.PathEditing.allowUnknownHops, isOn: $allowUnknownHops)
    } header: {
      Text(L10n.Settings.PathEditing.header)
    } footer: {
      Text(L10n.Settings.PathEditing.footer)
    }
    .themedRowBackground(theme)
  }
}
