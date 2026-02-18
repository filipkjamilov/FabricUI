import SwiftUI

/// Main theme configuration for FabricUI
/// Provides easy customization of colors, typography, and spacing
public struct FabricTheme: Sendable {
    public let colors: ColorPalette
    public let typography: Typography
    public let spacing: Spacing
    public let cornerRadius: CornerRadius

    public init(
        colors: ColorPalette = .material,
        typography: Typography = .system,
        spacing: Spacing = .default,
        cornerRadius: CornerRadius = .default
    ) {
        self.colors = colors
        self.typography = typography
        self.spacing = spacing
        self.cornerRadius = cornerRadius
    }

    /// Material Design inspired default theme
    public static let material = FabricTheme()

    /// Apple/iOS design inspired theme with rounded corners and subtle shadows
    public static let apple = FabricTheme(
        colors: .apple,
        typography: .system,
        spacing: .default,
        cornerRadius: CornerRadius(small: 8, medium: 12, large: 16)
    )

    /// Minimal flat design with sharp corners
    public static let flat = FabricTheme(
        colors: .material,
        typography: .system,
        spacing: .default,
        cornerRadius: CornerRadius(small: 0, medium: 0, large: 0)
    )

    /// Create a custom theme with your brand colors
    ///
    /// Example:
    /// ```swift
    /// let myTheme = FabricTheme.custom(
    ///     primary: .blue,
    ///     secondary: .purple,
    ///     typography: .custom(fontName: "Helvetica")
    /// )
    /// ```
    public static func custom(
        primary: Color,
        secondary: Color,
        background: Color = .white,
        surface: Color = Color(red: 0.95, green: 0.95, blue: 0.97),
        error: Color = .red,
        onPrimary: Color = .white,
        onSecondary: Color = .white,
        onBackground: Color = .black,
        onSurface: Color = .black,
        typography: Typography = .system,
        spacing: Spacing = .default,
        cornerRadius: CornerRadius = .default
    ) -> FabricTheme {
        let colors = ColorPalette(
            primary: primary,
            secondary: secondary,
            background: background,
            surface: surface,
            error: error,
            onPrimary: onPrimary,
            onSecondary: onSecondary,
            onBackground: onBackground,
            onSurface: onSurface
        )
        return FabricTheme(
            colors: colors,
            typography: typography,
            spacing: spacing,
            cornerRadius: cornerRadius
        )
    }
}

/// Color palette following Material Design principles
public struct ColorPalette: Sendable {
    public let primary: Color
    public let secondary: Color
    public let background: Color
    public let surface: Color
    public let error: Color
    public let onPrimary: Color
    public let onSecondary: Color
    public let onBackground: Color
    public let onSurface: Color

    public init(
        primary: Color,
        secondary: Color,
        background: Color,
        surface: Color,
        error: Color,
        onPrimary: Color,
        onSecondary: Color,
        onBackground: Color,
        onSurface: Color
    ) {
        self.primary = primary
        self.secondary = secondary
        self.background = background
        self.surface = surface
        self.error = error
        self.onPrimary = onPrimary
        self.onSecondary = onSecondary
        self.onBackground = onBackground
        self.onSurface = onSurface
    }

    /// Material Design default palette
    public static let material = ColorPalette(
        primary: Color(red: 0.38, green: 0.49, blue: 0.98),
        secondary: Color(red: 0.01, green: 0.66, blue: 0.96),
        background: .white,
        surface: Color(red: 0.95, green: 0.95, blue: 0.97),
        error: Color(red: 0.96, green: 0.26, blue: 0.21),
        onPrimary: .white,
        onSecondary: .white,
        onBackground: .black,
        onSurface: .black
    )

    /// Apple/iOS inspired color palette
    public static let apple = ColorPalette(
        primary: Color(red: 0.0, green: 0.48, blue: 1.0),        // iOS Blue
        secondary: Color(red: 1.0, green: 0.58, blue: 0.0),      // iOS Orange
        background: .white,
        surface: Color(red: 0.95, green: 0.95, blue: 0.97),
        error: Color(red: 1.0, green: 0.23, blue: 0.19),         // iOS Red
        onPrimary: .white,
        onSecondary: .white,
        onBackground: .black,
        onSurface: .black
    )
}

/// Typography system with easy font customization
public struct Typography: Sendable {
    public let displayFont: Font
    public let headlineFont: Font
    public let titleFont: Font
    public let bodyFont: Font
    public let labelFont: Font
    public let captionFont: Font

    public init(
        displayFont: Font,
        headlineFont: Font,
        titleFont: Font,
        bodyFont: Font,
        labelFont: Font,
        captionFont: Font
    ) {
        self.displayFont = displayFont
        self.headlineFont = headlineFont
        self.titleFont = titleFont
        self.bodyFont = bodyFont
        self.labelFont = labelFont
        self.captionFont = captionFont
    }

    /// System font with SF Pro
    public static let system = Typography(
        displayFont: .system(size: 34, weight: .bold),
        headlineFont: .system(size: 24, weight: .semibold),
        titleFont: .system(size: 20, weight: .semibold),
        bodyFont: .system(size: 16, weight: .regular),
        labelFont: .system(size: 14, weight: .medium),
        captionFont: .system(size: 12, weight: .regular)
    )

    /// Create custom typography with your own font
    public static func custom(
        fontName: String,
        displaySize: CGFloat = 34,
        headlineSize: CGFloat = 24,
        titleSize: CGFloat = 20,
        bodySize: CGFloat = 16,
        labelSize: CGFloat = 14,
        captionSize: CGFloat = 12
    ) -> Typography {
        Typography(
            displayFont: .custom(fontName, size: displaySize, relativeTo: .largeTitle),
            headlineFont: .custom(fontName, size: headlineSize, relativeTo: .title),
            titleFont: .custom(fontName, size: titleSize, relativeTo: .title2),
            bodyFont: .custom(fontName, size: bodySize, relativeTo: .body),
            labelFont: .custom(fontName, size: labelSize, relativeTo: .subheadline),
            captionFont: .custom(fontName, size: captionSize, relativeTo: .caption)
        )
    }
}

/// Spacing system for consistent layouts
public struct Spacing: Sendable {
    public let xs: CGFloat
    public let sm: CGFloat
    public let md: CGFloat
    public let lg: CGFloat
    public let xl: CGFloat

    public init(xs: CGFloat, sm: CGFloat, md: CGFloat, lg: CGFloat, xl: CGFloat) {
        self.xs = xs
        self.sm = sm
        self.md = md
        self.lg = lg
        self.xl = xl
    }

    public static let `default` = Spacing(
        xs: 4,
        sm: 8,
        md: 16,
        lg: 24,
        xl: 32
    )
}

/// Corner radius system
public struct CornerRadius: Sendable {
    public let small: CGFloat
    public let medium: CGFloat
    public let large: CGFloat

    public init(small: CGFloat, medium: CGFloat, large: CGFloat) {
        self.small = small
        self.medium = medium
        self.large = large
    }

    public static let `default` = CornerRadius(
        small: 4,
        medium: 8,
        large: 16
    )
}
