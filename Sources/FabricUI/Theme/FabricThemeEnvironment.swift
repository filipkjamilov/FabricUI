import SwiftUI

/// Environment key for FabricTheme
private struct FabricThemeKey: EnvironmentKey {
    static let defaultValue = FabricTheme.material
}

extension EnvironmentValues {
    public var fabricTheme: FabricTheme {
        get { self[FabricThemeKey.self] }
        set { self[FabricThemeKey.self] = newValue }
    }
}

extension View {
    /// Apply a FabricUI theme to the view hierarchy
    ///
    /// Example:
    /// ```swift
    /// ContentView()
    ///     .fabricTheme(.custom(
    ///         primary: .blue,
    ///         secondary: .purple
    ///     ))
    /// ```
    public func fabricTheme(_ theme: FabricTheme) -> some View {
        environment(\.fabricTheme, theme)
    }
}
