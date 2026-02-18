import SwiftUI

/// Text style variants following Material Design typography scale
public enum FabricTextStyle {
    case display
    case h1
    case h2
    case h3
    case h4
    case h5
    case h6
    case body1
    case body2
    case subtitle1
    case subtitle2
    case button
    case caption
    case overline

    func font(from typography: Typography) -> Font {
        switch self {
        case .display:
            return typography.displayFont
        case .h1:
            return typography.headlineFont
        case .h2:
            return .system(size: 22, weight: .semibold)
        case .h3:
            return typography.titleFont
        case .h4:
            return .system(size: 18, weight: .semibold)
        case .h5:
            return .system(size: 16, weight: .semibold)
        case .h6:
            return typography.labelFont.weight(.semibold)
        case .body1:
            return typography.bodyFont
        case .body2:
            return .system(size: 14, weight: .regular)
        case .subtitle1:
            return .system(size: 16, weight: .medium)
        case .subtitle2:
            return typography.labelFont
        case .button:
            return .system(size: 14, weight: .semibold)
        case .caption:
            return typography.captionFont
        case .overline:
            return .system(size: 10, weight: .medium)
        }
    }
}

/// ViewModifier that applies FabricUI text styling
public struct FabricTextStyleModifier: ViewModifier {
    @Environment(\.fabricTheme) private var theme
    let style: FabricTextStyle

    public func body(content: Content) -> some View {
        content
            .font(style.font(from: theme.typography))
    }
}

extension View {
    /// Apply a FabricUI text style to any SwiftUI Text view
    ///
    /// Example:
    /// ```swift
    /// Text("Hello World")
    ///     .fabricTextStyle(.h1)
    /// ```
    public func fabricTextStyle(_ style: FabricTextStyle) -> some View {
        modifier(FabricTextStyleModifier(style: style))
    }
}
