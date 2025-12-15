# Custom iOS Keyboard Extension

A complete, functional custom keyboard extension for iOS built with Swift and UIKit. This keyboard provides a clean QWERTY layout with all essential typing features.

## Features

- ✅ Full QWERTY alphabet layout (A-Z)
- ✅ Shift key for uppercase/lowercase toggle
- ✅ Space, Delete (backspace), and Return keys
- ✅ Smooth, responsive typing experience
- ✅ Clean UIKit-based UI with programmatic Auto Layout
- ✅ Compatible with iOS 13 and later
- ✅ Works in all apps that support third-party keyboards

## Project Structure

```
AppIos/
├── AppIos/                    # Main app target
│   ├── AppDelegate.swift
│   ├── SceneDelegate.swift
│   ├── ViewController.swift
│   └── Info.plist
├── KeyboardExtension/         # Keyboard extension target
│   ├── KeyboardViewController.swift
│   └── Info.plist
└── README.md
```

## Requirements

- Xcode 12.0 or later
- iOS 13.0 or later
- Swift 5.0 or later
- macOS 10.15 or later (for development)

## Building the Project

### Step 1: Create Xcode Project

1. Open Xcode
2. Create a new project:
   - Choose **iOS** → **App** template
   - Product Name: `AppIos`
   - Interface: **Storyboard** (we'll use programmatic UI)
   - Language: **Swift**
   - Organization Identifier: Your identifier (e.g., `com.yourname`)

### Step 2: Add Keyboard Extension Target

1. In Xcode, go to **File** → **New** → **Target**
2. Select **iOS** → **Custom Keyboard Extension**
3. Product Name: `KeyboardExtension`
4. Language: **Swift**
5. Click **Finish** and **Activate** when prompted

### Step 3: Replace Generated Files

Replace the auto-generated files with the provided code:

- Replace `KeyboardExtension/KeyboardViewController.swift` with the provided implementation
- Replace `KeyboardExtension/Info.plist` with the provided configuration
- Replace `AppIos/ViewController.swift` with the provided implementation
- Update `AppIos/AppDelegate.swift` and `AppIos/SceneDelegate.swift` as provided
- Update `AppIos/Info.plist` as provided

### Step 4: Configure Bundle Identifiers

1. Select the **AppIos** target
2. Go to **Signing & Capabilities**
3. Set your Team and Bundle Identifier (e.g., `com.yourname.AppIos`)

4. Select the **KeyboardExtension** target
5. Set Bundle Identifier to `com.yourname.AppIos.KeyboardExtension` (must be a child of the main app)

### Step 5: Build and Run

1. Select the **AppIos** scheme
2. Choose a simulator or device (iOS 13+)
3. Press **Cmd+R** to build and run

## Installing and Enabling the Keyboard

### On Simulator or Device

1. **Run the app** on your device/simulator
2. Open the **Settings** app
3. Navigate to **General** → **Keyboard** → **Keyboards**
4. Tap **Add New Keyboard...**
5. Under **Third-Party Keyboards**, select **AppIos Keyboard**
6. The keyboard is now added to your list

### Using the Keyboard

1. Open any app with a text field (Messages, Notes, Safari, Mail, etc.)
2. Tap in a text field to bring up the keyboard
3. **Tap and hold** the globe icon (🌐) or emoji icon on the default keyboard
4. Select **AppIos Keyboard** from the list
5. Start typing!

### Switching Between Keyboards

- **Tap the globe icon** (if visible) to cycle through keyboards
- **Tap and hold the globe icon** to see all available keyboards
- On iPad, the keyboard switcher appears in the bottom-right corner

## Testing

### Test in Different Apps

Test the keyboard in various apps to ensure compatibility:

- ✅ **Messages** - Send a text message
- ✅ **Notes** - Create a new note
- ✅ **Safari** - Type in the address bar or search field
- ✅ **Mail** - Compose an email
- ✅ **Reminders** - Create a reminder

### Test All Features

1. **Alphabet keys**: Type all letters A-Z
2. **Shift key**: 
   - Tap Shift, then a letter (should be uppercase)
   - Tap another letter (should be lowercase - shift auto-disables)
3. **Space**: Insert spaces between words
4. **Delete**: Remove characters with backspace
5. **Return**: Insert new lines

## Technical Details

### Architecture

- **Main App**: Minimal container app that explains how to enable the keyboard
- **Keyboard Extension**: Separate process running in a sandboxed environment
- **Entry Point**: `KeyboardViewController` (subclass of `UIInputViewController`)

### Key Components

- **UIStackView**: Used for nested layout (vertical stack for rows, horizontal stacks for keys)
- **UIButton**: Each key is a button with touch feedback
- **textDocumentProxy**: Interface for inserting/deleting text in the host app

### Limitations

- No access to user's typed text by default
- No background execution
- Network access requires "Allow Full Access" (not implemented in Phase 1)
- Strictly sandboxed environment

## Troubleshooting

### Keyboard Doesn't Appear

1. Make sure you've added it in Settings → General → Keyboard → Keyboards
2. Try restarting the device/simulator
3. Check that the extension target builds without errors

### Keyboard Crashes

1. Check Xcode console for error messages
2. Verify `Info.plist` configuration is correct
3. Ensure `NSExtensionPrincipalClass` matches your class name

### Can't Switch Keyboards

1. Make sure multiple keyboards are enabled in Settings
2. On iPhone, tap and hold the globe/emoji icon
3. On iPad, look for the keyboard switcher in the bottom-right

## Future Enhancements (Not Included)

- Numbers row (0-9)
- Symbol keys (!, @, #, etc.)
- Emoji support
- Themes/customization
- Text predictions
- Caps Lock (double-tap Shift)
- Full Access features

## License

This project is provided as-is for educational and development purposes.

## Support

For issues or questions:
1. Check the troubleshooting section above
2. Review Apple's [Custom Keyboard Extension Documentation](https://developer.apple.com/documentation/uikit/keyboards_and_input/creating_a_custom_keyboard)
3. Ensure all requirements are met (iOS 13+, proper bundle identifiers, etc.)

---

**Note**: This keyboard extension is designed to be lightweight and use only official Apple APIs. No third-party libraries or external dependencies are required.

