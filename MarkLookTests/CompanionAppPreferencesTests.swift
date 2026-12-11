import Foundation
import XCTest
@testable import MarkLook

final class CompanionAppPreferencesTests: XCTestCase {
    func testOnlyTheSelectedAppMatches() {
        withDefaults { defaults in
            defaults.set("org.gnu.Emacs", forKey: CompanionAppPreferences.bundleIdentifierKey)

            XCTAssertTrue(CompanionAppPreferences.matches("org.gnu.Emacs", defaults: defaults))
            XCTAssertFalse(CompanionAppPreferences.matches("org.gnu.Emacs.helper", defaults: defaults))
            XCTAssertFalse(CompanionAppPreferences.matches("com.apple.TextEdit", defaults: defaults))
            XCTAssertFalse(CompanionAppPreferences.matches(nil, defaults: defaults))
        }
    }

    func testDisabledByDefaultAndAfterClearingSelection() {
        withDefaults { defaults in
            let key = CompanionAppPreferences.bundleIdentifierKey
            XCTAssertFalse(CompanionAppPreferences.matches("org.gnu.Emacs", defaults: defaults))
            XCTAssertFalse(CompanionAppPreferences.matches(nil, defaults: defaults))

            defaults.set("org.gnu.Emacs", forKey: key)
            defaults.set("com.apple.TextEdit", forKey: key)
            XCTAssertFalse(CompanionAppPreferences.matches("org.gnu.Emacs", defaults: defaults))
            XCTAssertTrue(CompanionAppPreferences.matches("com.apple.TextEdit", defaults: defaults))

            defaults.removeObject(forKey: key)
            XCTAssertFalse(CompanionAppPreferences.matches("com.apple.TextEdit", defaults: defaults))
        }
    }

    func testCannotSelectThisAppOrAMissingIdentifier() {
        XCTAssertFalse(CompanionAppPreferences.canSelect(Bundle.main.bundleIdentifier))
        XCTAssertFalse(CompanionAppPreferences.canSelect(nil))
        XCTAssertFalse(CompanionAppPreferences.canSelect("  "))
        XCTAssertTrue(CompanionAppPreferences.canSelect("org.gnu.Emacs"))
    }

    private func withDefaults(_ body: (UserDefaults) -> Void) {
        let name = "CompanionAppPreferencesTests.\(UUID().uuidString)"
        let defaults = UserDefaults(suiteName: name)!
        defer { defaults.removePersistentDomain(forName: name) }
        body(defaults)
    }
}
