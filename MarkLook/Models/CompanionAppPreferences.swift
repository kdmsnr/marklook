import Foundation

enum CompanionAppPreferences {
    static let bundleIdentifierKey = "CompanionAppBundleIdentifier.v1"

    static func canSelect(_ bundleIdentifier: String?) -> Bool {
        guard let bundleIdentifier,
              !bundleIdentifier.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            return false
        }
        return bundleIdentifier != Bundle.main.bundleIdentifier
    }

    static func matches(_ activatedBundleIdentifier: String?, defaults: UserDefaults = .standard) -> Bool {
        guard let selected = defaults.string(forKey: bundleIdentifierKey),
              canSelect(selected) else { return false }
        return activatedBundleIdentifier == selected
    }
}
