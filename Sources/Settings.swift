import Foundation

/// User preferences, stored in UserDefaults and changed from the menu bar menu.
enum Settings {
    enum Corner: String, CaseIterable {
        case topLeft, topRight
        var title: String { self == .topLeft ? "Top Left" : "Top Right" }
    }

    enum ButtonSize: Int, CaseIterable {
        case small = 16, medium = 20, large = 24, extraLarge = 32
        var title: String { ["Small", "Medium", "Large", "Extra Large"][Self.allCases.firstIndex(of: self)!] }
    }

    private static let defaults = UserDefaults.standard

    static var corner: Corner {
        get { defaults.string(forKey: "corner").flatMap(Corner.init) ?? .topLeft }
        set { defaults.set(newValue.rawValue, forKey: "corner") }
    }

    static var buttonSize: ButtonSize {
        get { ButtonSize(rawValue: defaults.integer(forKey: "buttonSize")) ?? .medium }
        set { defaults.set(newValue.rawValue, forKey: "buttonSize") }
    }

    /// The close button is always there; these two are optional. Their keyboard shortcuts work either way.
    static var showMinimize: Bool {
        get { defaults.object(forKey: "showMinimize") as? Bool ?? true }
        set { defaults.set(newValue, forKey: "showMinimize") }
    }

    static var showFullScreen: Bool {
        get { defaults.object(forKey: "showFullScreen") as? Bool ?? true }
        set { defaults.set(newValue, forKey: "showFullScreen") }
    }

    static var buttons: [WindowAction] {
        [.close] + (showMinimize ? [.minimize] : []) + (showFullScreen ? [.fullScreen] : [])
    }

    /// Show buttons on every thumbnail instead of only the hovered one.
    static var alwaysShow: Bool {
        get { defaults.bool(forKey: "alwaysShow") }
        set { defaults.set(newValue, forKey: "alwaysShow") }
    }

    /// Quitting an app takes a second ⌥-click / ⌘Q within a few seconds.
    static var confirmQuit: Bool {
        get { defaults.bool(forKey: "confirmQuit") }
        set { defaults.set(newValue, forKey: "confirmQuit") }
    }
}
