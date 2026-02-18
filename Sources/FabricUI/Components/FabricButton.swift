import SwiftUI

/// Button style variant for FabricUI
public enum FabricButtonVariant {
    case filled
    case outlined
    case text
}

/// Size variants for buttons
public enum FabricButtonSize {
    case small
    case medium
    case large

    var padding: EdgeInsets {
        switch self {
        case .small:
            return EdgeInsets(top: 6, leading: 12, bottom: 6, trailing: 12)
        case .medium:
            return EdgeInsets(top: 10, leading: 16, bottom: 10, trailing: 16)
        case .large:
            return EdgeInsets(top: 14, leading: 24, bottom: 14, trailing: 24)
        }
    }

    var fontSize: CGFloat {
        switch self {
        case .small: return 12
        case .medium: return 14
        case .large: return 16
        }
    }
}

/// FabricUI ButtonStyle implementation
public struct FabricButtonStyle: ButtonStyle {
    @Environment(\.fabricTheme) private var theme
    @Environment(\.isEnabled) private var isEnabled

    let variant: FabricButtonVariant
    let size: FabricButtonSize
    let color: Color?

    public init(
        variant: FabricButtonVariant = .filled,
        size: FabricButtonSize = .medium,
        color: Color? = nil
    ) {
        self.variant = variant
        self.size = size
        self.color = color
    }

    public func makeBody(configuration: Configuration) -> some View {
        let primaryColor = color ?? theme.colors.primary

        configuration.label
            .font(.system(size: size.fontSize, weight: .semibold))
            .foregroundStyle(foregroundColor(primaryColor: primaryColor))
            .padding(size.padding)
            .frame(maxWidth: .infinity)
            .background(backgroundColor(primaryColor: primaryColor))
            .overlay(
                RoundedRectangle(cornerRadius: theme.cornerRadius.medium)
                    .stroke(borderColor(primaryColor: primaryColor), lineWidth: variant == .outlined ? 1.5 : 0)
            )
            .clipShape(RoundedRectangle(cornerRadius: theme.cornerRadius.medium))
            .scaleEffect(configuration.isPressed ? 0.97 : 1.0)
            .opacity(isEnabled ? 1.0 : 0.5)
            .shadow(
                color: variant == .filled ? primaryColor.opacity(0.3) : .clear,
                radius: variant == .filled ? 4 : 0,
                y: variant == .filled ? 2 : 0
            )
            .animation(.easeInOut(duration: 0.1), value: configuration.isPressed)
    }

    private func backgroundColor(primaryColor: Color) -> Color {
        switch variant {
        case .filled:
            return primaryColor
        case .outlined, .text:
            return .clear
        }
    }

    private func foregroundColor(primaryColor: Color) -> Color {
        switch variant {
        case .filled:
            return color != nil ? .white : theme.colors.onPrimary
        case .outlined, .text:
            return primaryColor
        }
    }

    private func borderColor(primaryColor: Color) -> Color {
        variant == .outlined ? primaryColor : .clear
    }
}

// Convenience extensions for easier usage
extension ButtonStyle where Self == FabricButtonStyle {
    /// Filled button style with Material Design elevation
    public static func fabricFilled(
        size: FabricButtonSize = .medium,
        color: Color? = nil
    ) -> FabricButtonStyle {
        FabricButtonStyle(variant: .filled, size: size, color: color)
    }

    /// Outlined button style with border
    public static func fabricOutlined(
        size: FabricButtonSize = .medium,
        color: Color? = nil
    ) -> FabricButtonStyle {
        FabricButtonStyle(variant: .outlined, size: size, color: color)
    }

    /// Text button style (no background or border)
    public static func fabricText(
        size: FabricButtonSize = .medium,
        color: Color? = nil
    ) -> FabricButtonStyle {
        FabricButtonStyle(variant: .text, size: size, color: color)
    }

    /// Default fabric button style (filled, medium)
    public static var fabric: FabricButtonStyle {
        FabricButtonStyle(variant: .filled, size: .medium, color: nil)
    }
}
