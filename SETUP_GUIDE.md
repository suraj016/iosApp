# Quick Setup Guide for Xcode

This guide will help you set up the Xcode project from the provided source files.

## Prerequisites

- Xcode 12.0 or later
- macOS 10.15 or later
- iOS 13.0+ simulator or device

## Step-by-Step Setup

### 1. Create New Xcode Project

1. Open **Xcode**
2. Select **File** → **New** → **Project...**
3. Choose **iOS** → **App**
4. Configure:
   - **Product Name**: `AppIos`
   - **Team**: Select your development team
   - **Organization Identifier**: e.g., `com.yourname`
   - **Interface**: **Storyboard**
   - **Language**: **Swift**
   - **Storage**: **None** (or Core Data if you prefer)
5. Click **Next** and choose a location
6. Click **Create**

### 2. Add Keyboard Extension Target

1. In Xcode, select **File** → **New** → **Target...**
2. Choose **iOS** → **Custom Keyboard Extension**
3. Configure:
   - **Product Name**: `KeyboardExtension`
   - **Language**: **Swift**
4. Click **Finish**
5. When prompted "Activate 'KeyboardExtension' scheme?", click **Cancel** (we'll use the main app scheme)

### 3. Replace Generated Files

#### Main App Files

Replace these files in the `AppIos` group:

- **AppDelegate.swift** - Replace with provided file
- **SceneDelegate.swift** - Replace with provided file  
- **ViewController.swift** - Replace with provided file
- **Info.plist** - Replace with provided file
- **LaunchScreen.storyboard** - Replace with provided file (or keep default)

#### Keyboard Extension Files

Replace these files in the `KeyboardExtension` group:

- **KeyboardViewController.swift** - Replace with provided file
- **Info.plist** - Replace with provided file

### 4. Configure Bundle Identifiers

1. Select the **AppIos** project in the navigator
2. Select the **AppIos** target
3. Go to **Signing & Capabilities** tab
4. Set:
   - **Bundle Identifier**: `com.yourname.AppIos` (replace `yourname` with your identifier)
   - **Team**: Your development team

5. Select the **KeyboardExtension** target
6. Go to **Signing & Capabilities** tab
7. Set:
   - **Bundle Identifier**: `com.yourname.AppIos.KeyboardExtension` (must be a child of main app)
   - **Team**: Same team as main app

### 5. Verify Info.plist Configuration

#### KeyboardExtension Info.plist

Ensure the `NSExtensionPrincipalClass` is set correctly:

```xml
<key>NSExtensionPrincipalClass</key>
<string>$(PRODUCT_MODULE_NAME).KeyboardViewController</string>
```

This should match your module name. If your project has a different module name, adjust accordingly.

### 6. Build Settings (Optional)

1. Select the **KeyboardExtension** target
2. Go to **Build Settings**
3. Search for **Product Module Name**
4. Ensure it matches what's in Info.plist (usually `KeyboardExtension`)

### 7. Build and Run

1. Select the **AppIos** scheme (not KeyboardExtension)
2. Choose a simulator or device (iOS 13.0+)
3. Press **Cmd+B** to build
4. If build succeeds, press **Cmd+R** to run

### 8. Enable Keyboard on Device/Simulator

1. After the app launches, go to **Settings** app
2. Navigate to **General** → **Keyboard** → **Keyboards**
3. Tap **Add New Keyboard...**
4. Under **Third-Party Keyboards**, select **AppIos Keyboard**
5. The keyboard is now available!

### 9. Test the Keyboard

1. Open **Notes** app
2. Create a new note
3. Tap in the text field
4. **Tap and hold** the globe/emoji icon
5. Select **AppIos Keyboard**
6. Start typing!

## Troubleshooting

### Build Errors

**Error: "No such module 'UIKit'"**
- Ensure you're building for iOS, not macOS
- Check Deployment Target is iOS 13.0+

**Error: "Undefined symbol: KeyboardViewController"**
- Verify Info.plist `NSExtensionPrincipalClass` matches your class name
- Check that the class is marked as `@objc` if needed (not required for UIInputViewController subclasses)

**Error: Code signing issues**
- Ensure both targets have valid signing certificates
- Bundle identifiers must be unique and properly nested

### Keyboard Doesn't Appear

1. Verify keyboard is added in Settings
2. Restart the device/simulator
3. Check that the extension target builds successfully
4. Try removing and re-adding the keyboard in Settings

### Keyboard Crashes

1. Check Xcode console for error messages
2. Verify all files are properly added to the KeyboardExtension target
3. Ensure Info.plist configuration is correct

## File Structure After Setup

```
AppIos.xcodeproj
├── AppIos/
│   ├── AppDelegate.swift
│   ├── SceneDelegate.swift
│   ├── ViewController.swift
│   ├── Info.plist
│   └── LaunchScreen.storyboard
└── KeyboardExtension/
    ├── KeyboardViewController.swift
    └── Info.plist
```

## Next Steps

- Test in different apps (Messages, Safari, Mail)
- Customize the keyboard appearance
- Add additional features (numbers, symbols, etc.)

---

**Note**: If you encounter any issues, refer to the main README.md for detailed troubleshooting steps.

