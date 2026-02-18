# FabricUI - Development Documentation

This document provides context for AI assistants (Claude or others) picking up this project.

## Project Overview

**FabricUI** is a Material Design inspired SwiftUI component library that provides customizable UI components with a focus on easy theming and developer experience. The library follows SwiftUI's native patterns using ViewModifiers and ButtonStyles rather than wrapper components.

## Design Philosophy

1. **Native SwiftUI Patterns**: Use ViewModifiers and native protocols (ButtonStyle, etc.) instead of wrapper components
2. **Easy Theming**: Simple API for customizing colors, typography, and spacing
3. **Flexibility**: Developers can use FabricUI alongside standard SwiftUI modifiers
4. **Type Safety**: Leverage Swift's type system for compile-time safety
5. **Material Design Inspired**: Following Material Design principles while being SwiftUI-native

## Architecture

### Directory Structure

```
FabricUI/
├── Package.swift                 # SPM configuration
├── README.md                     # User-facing documentation
├── CLAUDE.md                     # This file - AI assistant context
├── Sources/
│   └── FabricUI/
│       ├── FabricUI.swift       # Main entry point
│       ├── Theme/               # Theming system
│       │   ├── FabricTheme.swift           # Theme configuration
│       │   └── FabricThemeEnvironment.swift # Environment values
│       └── Components/          # UI Components
│           ├── FabricButton.swift          # ButtonStyle implementation
│           ├── FabricText.swift            # Text style modifiers
│           └── FabricTextField.swift       # TextField modifiers
└── Tests/
    └── FabricUITests/
```

### Core Components

#### 1. Theme System (`Theme/`)

**FabricTheme.swift** - Main theme configuration with:
- `FabricTheme`: Main struct containing all theme properties (Sendable for Swift 6)
- `ColorPalette`: Material Design color system (primary, secondary, surface, etc.)
- `Typography`: Font system with display/heading/body styles
- `Spacing`: Consistent spacing scale (xs, sm, md, lg, xl)
- `CornerRadius`: Border radius system (small, medium, large)

**FabricThemeEnvironment.swift** - SwiftUI Environment integration:
- `@Environment(\.fabricTheme)` for accessing theme in components
- `.fabricTheme(.material)` modifier to apply theme to view hierarchy

**Key Design Decision**: All theme structs conform to `Sendable` for Swift 6 concurrency safety.

#### 2. Text Styles (`Components/FabricText.swift`)

Uses **ViewModifier pattern** for text styling:

```swift
Text("Hello").fabricTextStyle(.h1)
```

**Available Styles**:
- `.display` - Largest text (34pt)
- `.h1` to `.h6` - Heading hierarchy
- `.body1`, `.body2` - Body text
- `.subtitle1`, `.subtitle2` - Subtitles
- `.button` - Button text
- `.caption` - Small text
- `.overline` - All caps small text

**Implementation**: `FabricTextStyleModifier` reads from `@Environment(\.fabricTheme)` and applies the appropriate font.

#### 3. Button Styles (`Components/FabricButton.swift`)

Uses **ButtonStyle protocol** (native SwiftUI):

```swift
Button("Click") { }
    .buttonStyle(.fabricFilled())
    .buttonStyle(.fabricOutlined(size: .large))
    .buttonStyle(.fabricText(color: .purple))
```

**Variants**:
- `fabricFilled()` - Solid background with elevation shadow
- `fabricOutlined()` - Border only, no background
- `fabricText()` - No background or border

**Sizes**: `.small`, `.medium`, `.large`

**Key Features**:
- Press animation (scale effect)
- Material Design elevation (shadow)
- Disabled state handling
- Custom color support
- Uses `@Environment(\.fabricTheme)` for theming
- Uses `@Environment(\.isEnabled)` for disabled state

#### 4. Text Field Styles (`Components/FabricTextField.swift`)

Uses **ViewModifier pattern** for text fields:

```swift
TextField("", text: $email)
    .fabricTextFieldStyle("Email", helperText: "Required")

SecureField("", text: $password)
    .fabricTextFieldStyle("Password", errorMessage: "Invalid")
```

**Variants**:
- `.outlined` - Border with transparent background
- `.filled` - Filled background with border

**Features**:
- Floating label animation
- Error state with red styling
- Helper text support
- Focus state handling with `@FocusState`
- Material Design 56pt height standard

**Key Implementation**: Uses `@FocusState` for managing focus and animating border/label colors.

## Usage Examples

### Basic Setup

```swift
import SwiftUI
import FabricUI

@main
struct MyApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .fabricTheme(.material)  // Apply theme
        }
    }
}
```

### Custom Theme

```swift
let customTheme = FabricTheme.custom(
    primary: .blue,
    secondary: .purple,
    typography: .custom(fontName: "YourFont")
)

ContentView()
    .fabricTheme(customTheme)
```

### Typography

```swift
VStack {
    Text("Main Title").fabricTextStyle(.h1)
    Text("Subtitle").fabricTextStyle(.subtitle1)
    Text("Body content").fabricTextStyle(.body1)
}
```

### Buttons

```swift
VStack {
    Button("Primary") { }
        .buttonStyle(.fabricFilled())

    Button("Secondary") { }
        .buttonStyle(.fabricOutlined())

    Button("Tertiary") { }
        .buttonStyle(.fabricText())

    Button("Custom") { }
        .buttonStyle(.fabricFilled(size: .large, color: .green))
}
```

### Text Fields

```swift
@State private var email = ""
@State private var password = ""

VStack {
    TextField("", text: $email)
        .fabricTextFieldStyle("Email", helperText: "Required")

    SecureField("", text: $password)
        .fabricTextFieldStyle("Password", errorMessage: validationError)

    TextField("", text: $name)
        .fabricTextFieldStyle("Name", variant: .filled)
}
```

## Key Design Decisions & Rationale

### 1. ViewModifiers Over Wrapper Components

**Decision**: Use `.fabricTextStyle()` instead of `FabricText("Hello")`

**Rationale**:
- More SwiftUI-native (follows `.font()`, `.buttonStyle()` pattern)
- Better composition with other modifiers
- Developers already understand this pattern
- More flexible - can combine with any Text modifiers

### 2. ButtonStyle Protocol

**Decision**: Implement native `ButtonStyle` protocol

**Rationale**:
- SwiftUI's recommended approach
- Works with any Button content (not just text)
- Automatic integration with Button's gesture handling
- Can be used with `.buttonStyle()` just like native styles

### 3. Sendable Conformance

**Decision**: All theme structs conform to `Sendable`

**Rationale**:
- Swift 6 concurrency safety
- Prevents data race warnings
- Future-proof the library
- Required for static properties in Swift 6

### 4. Environment-Based Theming

**Decision**: Use SwiftUI's Environment for theme propagation

**Rationale**:
- SwiftUI's standard pattern for app-wide configuration
- Automatic propagation down view hierarchy
- Can be overridden at any level
- Type-safe and performant

### 5. Material Design Sizing

**Decision**: Fixed component heights (e.g., 56pt for text fields)

**Rationale**:
- Material Design specification compliance
- Consistent touch targets
- Predictable layouts
- Professional appearance

## Common Tasks

### Adding a New Component

1. Create file in `Sources/FabricUI/Components/`
2. Implement as ViewModifier or ButtonStyle/PrimitiveButtonStyle
3. Read theme from `@Environment(\.fabricTheme)`
4. Add public extension on `View` or `ButtonStyle`
5. Document in README.md
6. Add example to DesignLab showcase app

### Modifying Theme System

1. Update structs in `FabricTheme.swift`
2. Ensure `Sendable` conformance
3. Update `.material` default if needed
4. Update `custom()` factory method
5. Test with DesignLab app

### Adding New Text Styles

1. Add case to `FabricTextStyle` enum
2. Add font mapping in `font(from:)` method
3. Update README documentation

## Testing Strategy

**Current State**: Basic build testing via Swift Package Manager

**Recommended Additions**:
- Unit tests for theme calculations
- Snapshot tests for component rendering
- Integration tests with DesignLab app
- Accessibility tests (VoiceOver, Dynamic Type)

## Future Enhancements

Potential components to add:
- Cards/Surfaces with elevation
- Switches/Toggles
- Checkboxes/Radio buttons
- Progress indicators (linear, circular)
- Chips/Tags
- Snackbars/Toasts
- Bottom sheets
- Dialogs/Alerts
- List items
- App bars
- Navigation components

## Platform Support

- **iOS**: 17.0+
- **macOS**: 14.0+
- **Swift**: 6.2+
- **Xcode**: Latest stable

## Dependencies

**None** - Pure SwiftUI with no external dependencies

## Distribution

- Swift Package Manager (SPM)
- Local package for development
- Ready for GitHub publication

## Project History

1. **Initial creation**: Basic package structure with wrapper components
2. **Theme system**: Color palettes, typography, spacing, corner radius
3. **First components**: FabricButton, FabricText, FabricTextField as wrapper views
4. **API refactor**: Converted to ViewModifier/ButtonStyle pattern for better SwiftUI integration
5. **Current state**: Production-ready with modifier-based API

## Known Issues / Limitations

1. **TextField focus management**: `@FocusState` in modifier has limitations - consider wrapper view if advanced focus control needed
2. **Custom fonts**: Requires fonts to be included in host app, not bundled with package
3. **Dark mode**: Colors are static - consider adding dark mode variants to theme
4. **Accessibility**: Basic support - needs explicit accessibility testing
5. **Platform differences**: iOS-focused - macOS might need adjustments

## Build & Development

### Building the Package

```bash
cd FabricUI
swift build
```

### Running Tests

```bash
swift test
```

### Using in DesignLab

The DesignLab app in the parent directory serves as:
- Showcase/demo app
- Component gallery
- Development testing environment
- Visual regression testing

### Code Style

- 4-space indentation
- PascalCase for types
- camelCase for properties/methods
- Use `// MARK:` for organization
- Document public APIs with `///` comments
- Keep functions focused and small

## Questions for Future Development

- Should we support custom transitions/animations?
- Do we need a dark mode variant in the theme?
- Should we add RTL (right-to-left) language support?
- Do we want to support iOS 16 / macOS 13?
- Should we add haptic feedback options?
- Do we need a form validation system?

## Resources

- [Material Design Guidelines](https://m3.material.io/)
- [SwiftUI Documentation](https://developer.apple.com/documentation/swiftui)
- [Swift Package Manager](https://swift.org/package-manager/)

---

**Last Updated**: February 18, 2026
**Version**: 0.1.0
**Maintained By**: Ciconia Team
