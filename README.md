# FabricUI

A customizable SwiftUI component library with multiple design system presets (Material, Apple, Flat) and easy theme customization.

## Features

- 🎨 **Multiple Design Systems**: Material Design, Apple/iOS, and Flat presets
- 🎭 **Easy Theming**: Customize colors, typography, spacing, and corner radius
- 🧩 **Native SwiftUI**: Uses ViewModifiers and ButtonStyle protocol
- 📦 **Swift Package Manager**: Easy integration
- 🎯 **Type-Safe**: Leverage Swift's type system
- 🚀 **Lightweight**: Zero dependencies

## Installation

### Swift Package Manager

Add FabricUI to your project via Xcode:
1. File → Add Package Dependencies
2. Enter: `https://github.com/filipkjamilov/FabricUI.git`
3. Select version `0.1.0` or later

Or add it to your `Package.swift`:

```swift
dependencies: [
    .package(url: "https://github.com/filipkjamilov/FabricUI.git", from: "0.1.0")
]
```

## Quick Start

### 1. Choose a Design System

```swift
import SwiftUI
import FabricUI

@main
struct MyApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .fabricTheme(.material)  // Material Design
                // .fabricTheme(.apple)  // Apple/iOS style
                // .fabricTheme(.flat)   // Flat design
        }
    }
}
```

### 2. Use Components with Native SwiftUI

```swift
import FabricUI

struct ContentView: View {
    @State private var email = ""
    @State private var password = ""

    var body: some View {
        VStack(spacing: 16) {
            // Text with typography styles
            Text("Welcome Back")
                .fabricTextStyle(.h1)

            Text("Sign in to continue")
                .fabricTextStyle(.body2)

            // Text fields
            TextField("", text: $email)
                .fabricTextFieldStyle("Email")

            SecureField("", text: $password)
                .fabricTextFieldStyle("Password")

            // Buttons with styles
            Button("Sign In") {
                print("Sign in tapped")
            }
            .buttonStyle(.fabricFilled())

            Button("Create Account") {
                print("Create account")
            }
            .buttonStyle(.fabricOutlined())
        }
        .padding()
    }
}
```

### 3. Create Your Brand Theme

```swift
// Simple customization
let myTheme = FabricTheme.custom(
    primary: Color(red: 0.2, green: 0.4, blue: 0.9),
    secondary: Color(red: 1.0, green: 0.3, blue: 0.5)
)

// Advanced customization
let brandTheme = FabricTheme.custom(
    primary: Color(hex: "FF6B6B"),
    secondary: Color(hex: "4ECDC4"),
    background: .white,
    surface: Color(red: 0.98, green: 0.98, blue: 0.98),
    typography: .custom(fontName: "Avenir"),
    spacing: Spacing(xs: 4, sm: 8, md: 16, lg: 24, xl: 32),
    cornerRadius: CornerRadius(small: 8, medium: 12, large: 20)
)

ContentView()
    .fabricTheme(brandTheme)
```

## Design System Presets

FabricUI includes three built-in design systems:

### Material Design (`.material`)
- Vibrant blue/cyan color scheme
- 4-8px corner radius
- Subtle elevation shadows
- Based on Material Design 3 principles

### Apple/iOS (`.apple`)
- iOS system blue and orange
- 8-16px corner radius (more rounded)
- Minimal shadows
- Clean, Apple-like aesthetic

### Flat (`.flat`)
- Material colors with no corner radius
- Sharp, modern look
- No shadows or elevation
- Minimalist design

## Components

### Buttons

```swift
// Using native Button with FabricUI styles
Button("Primary Action") { }
    .buttonStyle(.fabricFilled())

Button("Secondary Action") { }
    .buttonStyle(.fabricOutlined())

Button("Tertiary Action") { }
    .buttonStyle(.fabricText())

// Custom color
Button("Custom") { }
    .buttonStyle(.fabricFilled(color: .purple))

// Different sizes
Button("Small") { }.buttonStyle(.fabricFilled(size: .small))
Button("Large") { }.buttonStyle(.fabricFilled(size: .large))

// Disabled state
Button("Disabled") { }
    .buttonStyle(.fabricFilled())
    .disabled(true)
```

### Text Styles

```swift
// Using native Text with FabricUI typography
Text("Display Text").fabricTextStyle(.display)
Text("H1 Heading").fabricTextStyle(.h1)
Text("H2 Heading").fabricTextStyle(.h2)
Text("Body Text").fabricTextStyle(.body1)
Text("Caption").fabricTextStyle(.caption)
Text("OVERLINE").fabricTextStyle(.overline)
```

Available styles: `.display`, `.h1`, `.h2`, `.h3`, `.h4`, `.h5`, `.h6`, `.body1`, `.body2`, `.subtitle1`, `.subtitle2`, `.button`, `.caption`, `.overline`

### Text Fields

```swift
// Using native TextField/SecureField with FabricUI styling
TextField("", text: $text)
    .fabricTextFieldStyle("Label")

// With helper text
TextField("", text: $email)
    .fabricTextFieldStyle("Email", helperText: "Enter your email address")

// With error
TextField("", text: $username)
    .fabricTextFieldStyle("Username", errorMessage: "Username is required")

// Filled variant
TextField("", text: $name)
    .fabricTextFieldStyle("Name", variant: .filled)

// Secure field
SecureField("", text: $password)
    .fabricTextFieldStyle("Password")

// With error
FabricTextField.outlined(
    "Password",
    text: $password,
    errorMessage: "Password is required",
    isSecure: true
)
```

## Theming

### Color Palette

```swift
let customTheme = FabricTheme.custom(
    primary: Color(hex: "6200EE"),
    secondary: Color(hex: "03DAC6"),
    background: .white,
    surface: Color(.systemGray6),
    error: .red
)
```

### Typography

```swift
// Use system fonts
let theme = FabricTheme(typography: .system)

// Use custom fonts
let customTypography = Typography.custom(
    fontName: "YourCustomFont",
    displaySize: 34,
    headlineSize: 24,
    titleSize: 20,
    bodySize: 16,
    labelSize: 14,
    captionSize: 12
)

let theme = FabricTheme(typography: customTypography)
```

### Spacing

```swift
let customSpacing = Spacing(
    xs: 4,
    sm: 8,
    md: 16,
    lg: 24,
    xl: 32
)

let theme = FabricTheme(spacing: customSpacing)
```

## License

MIT License - feel free to use in your projects!

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.
