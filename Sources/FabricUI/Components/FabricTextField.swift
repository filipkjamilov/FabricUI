import SwiftUI

/// Input field style variants
public enum FabricTextFieldVariant {
    case outlined
    case filled
}

/// ViewModifier for FabricUI text field styling
public struct FabricTextFieldModifier: ViewModifier {
    @Environment(\.fabricTheme) private var theme
    @FocusState private var isFocused: Bool

    let label: String
    let variant: FabricTextFieldVariant
    let errorMessage: String?
    let helperText: String?

    public func body(content: Content) -> some View {
        VStack(alignment: .leading, spacing: theme.spacing.xs) {
            ZStack(alignment: .leading) {
                // Background
                RoundedRectangle(cornerRadius: theme.cornerRadius.small)
                    .fill(backgroundColor)
                    .overlay(
                        RoundedRectangle(cornerRadius: theme.cornerRadius.small)
                            .stroke(borderColor, lineWidth: isFocused ? 2 : 1)
                    )

                // Content with floating label
                VStack(alignment: .leading, spacing: 2) {
                    // Floating label
                    Text(label)
                        .font(.system(size: 12, weight: .medium))
                        .foregroundStyle(labelColor)
                        .padding(.top, theme.spacing.xs)
                        .padding(.horizontal, theme.spacing.md)

                    // Input field
                    content
                        .font(theme.typography.bodyFont)
                        .foregroundStyle(theme.colors.onSurface)
                        .focused($isFocused)
                        .padding(.horizontal, theme.spacing.md)
                        .padding(.bottom, theme.spacing.md)
                }
            }
            .frame(height: 56)
            .animation(.easeInOut(duration: 0.2), value: isFocused)

            // Helper or error text
            if let errorMessage = errorMessage {
                Text(errorMessage)
                    .font(.system(size: 12))
                    .foregroundStyle(theme.colors.error)
                    .padding(.horizontal, theme.spacing.md)
            } else if let helperText = helperText {
                Text(helperText)
                    .font(.system(size: 12))
                    .foregroundStyle(theme.colors.onSurface.opacity(0.6))
                    .padding(.horizontal, theme.spacing.md)
            }
        }
    }

    private var backgroundColor: Color {
        switch variant {
        case .outlined:
            return .clear
        case .filled:
            return theme.colors.surface
        }
    }

    private var borderColor: Color {
        if let _ = errorMessage {
            return theme.colors.error
        }
        return isFocused ? theme.colors.primary : theme.colors.onSurface.opacity(0.3)
    }

    private var labelColor: Color {
        if let _ = errorMessage {
            return theme.colors.error
        }
        return isFocused ? theme.colors.primary : theme.colors.onSurface.opacity(0.6)
    }
}

extension View {
    /// Apply FabricUI text field styling
    ///
    /// Example:
    /// ```swift
    /// TextField("", text: $email)
    ///     .fabricTextFieldStyle("Email", variant: .outlined)
    /// ```
    public func fabricTextFieldStyle(
        _ label: String,
        variant: FabricTextFieldVariant = .outlined,
        errorMessage: String? = nil,
        helperText: String? = nil
    ) -> some View {
        modifier(FabricTextFieldModifier(
            label: label,
            variant: variant,
            errorMessage: errorMessage,
            helperText: helperText
        ))
    }
}
