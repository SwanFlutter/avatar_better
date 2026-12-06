
# Avatar Better

A complete Flutter package for implementing customizable avatars and profile images with various styling options and interactive features.

<img width="387" height="865" alt="1" src="https://github.com/user-attachments/assets/ef76f50b-9ab9-43ca-831a-d6c71bf174f3" />


## Table of Contents

- [Features](#features)
- [Screenshots](#screenshots)
- [Installation](#installation)
  - [Requirements](#requirements)
- [Basic Usage](#basic-usage)
  - [Simple Avatar](#simple-avatar)
  - [Avatar with Network Image](#avatar-with-network-image)
  - [Avatar with PageView on Tap](#avatar-with-pageview-on-tap)
  - [Profile Avatar with Image Picker](#profile-avatar-with-image-picker)
- [Advanced Usage](#advanced-usage)
  - [Custom Styling](#custom-styling)
  - [PageView with Custom Options](#pageview-with-custom-options)
  - [Profile with Image Picker and Custom Bottom Sheet](#profile-with-image-picker-and-custom-bottom-sheet)
- [Configuration](#configuration)
  - [Avatar Properties](#avatar-properties)
  - [Profile Properties](#profile-properties)
  - [ProfileImageViewerOptions Properties](#profileimagevieweroptions-properties)
  - [BottomSheetStyles Properties](#bottomsheetstyles-properties)
  - [OptionsCrop Properties](#optionscrop-properties)
- [Platform Support](#platform-support)
- [Related Packages](#related-packages)
- [Contact & Support](#contact--support)

## Features

✔️ **Initial Text Display** - Shows initials when no image is provided, and while an image is still loading (or if it fails to load)
✔️ **Random Colors** - Generates vivid colors from the text across the full hue wheel
✔️ **Random Linear Gradients** - Creates smooth gradients from a 66-palette spectrum
✔️ **Border Support** - Add customizable borders around avatars
✔️ **Gradient Borders** - Apply gradient colors to avatar borders
✔️ **Multiple Image Sources** - Support for assets, network, and selected images
✔️ **Image Cropping** - Cross-platform image cropping functionality
✔️ **Interactive PageView** - View avatars in an interactive full-screen mode
✔️ **Platform Support** - Works on Android, iOS, Web, Windows, macOS, and Linux

## Screenshots

<img width="1263" height="681" alt="2" src="https://github.com/user-attachments/assets/7f59f68a-ac8f-4028-ad42-ee443c2a9ab8" />


![avatar2](https://github.com/user-attachments/assets/6aa52c2f-cacb-419f-b33e-1ba0da30c454)![avatar1](https://github.com/user-attachments/assets/13031a8f-1e5f-489c-98a9-720046a9ce8d)

![avatar](https://github.com/user-attachments/assets/42da29bc-a1bf-433b-a78d-65032c2971aa)

## Installation

Add this to your package's `pubspec.yaml` file:

```yaml
dependencies:
  avatar_better: ^1.1.0
```

Then run:

```bash
flutter pub get
```

### Requirements

| Requirement | Version        |
|-------------|----------------|
| Flutter     | `>= 3.50.0`    |
| Dart        | `>= 3.14.0`    |

The package is built on [`material_ui`](https://pub.dev/packages/material_ui), the Material library used by Flutter 3.50+.

## Basic Usage

Import the package:

```dart
import 'package:avatar_better/avatar_better.dart';
```

### Simple Avatar

```dart
Avatar(
  text: "John Doe",
  radius: 35,
  randomColor: true,
)
```

### Avatar with Network Image

```dart
Avatar(
  text: "John Doe",
  radius: 50,
  imageNetwork: "https://example.com/profile.jpg",
)
```

### Avatar with PageView on Tap

```dart
Avatar(
  text: "John Doe",
  radius: 50,
  showPageViewOnTap: true,
  imageNetwork: "https://example.com/profile.jpg",
)
```

### Profile Avatar with Image Picker

```dart
Avatar.profile(
  text: "John Doe",
  radius: 50,
  onPickerChange: (file) {
    // Handle the selected file
  },
)
```

## Advanced Usage

### Custom Styling

```dart
Avatar(
  text: "John Doe",
  radius: 50,
  randomGradient: true,
  isBorderAvatar: true,
  widthBorder: 5.0,
  gradientWidthBorder: const LinearGradient(
    colors: [Colors.purple, Colors.blue],
  ),
  style: const TextStyle(
    fontSize: 20,
    color: Colors.white,
    fontWeight: FontWeight.bold,
  ),
)
```

### PageView with Custom Options

```dart
Avatar(
  text: "John Doe",
  radius: 50,
  showPageViewOnTap: true,
  imageNetwork: "https://example.com/profile.jpg",
  profileImageViewerOptions: ProfileImageViewerOptions(
    fitBackgroundImage: BoxFit.cover,
    backgroundColorPageViewAppBar: Colors.black,
    backBottomColorPageView: Colors.white,
  ),
)
```

### Profile with Image Picker and Custom Bottom Sheet

```dart
Avatar.profile(
  text: "John Doe",
  radius: 50,
  bottomSheetStyles: BottomSheetStyles(
    backgroundColor: Colors.blue,
    elevation: 4,
    middleText: 'OR',
    middleTextStyle: const TextStyle(color: Colors.white),
  ),
  onPickerChange: (file) {
    // Handle the selected file
  },
  optionsCrop: OptionsCrop(
    // Customize cropping options
  ),
)
```

## Configuration

### Avatar Properties

| Property                      | Type                          | Description                                                      |
|-------------------------------|-------------------------------|------------------------------------------------------------------|
| `text`                        | `String?`                     | The text to display as initials when no image is available (required) |
| `radius`                      | `double?`                     | The radius of the avatar (default: 35)                           |
| `widthBorder`                 | `double`                      | Width of the avatar border (default: 5.0)                        |
| `isBorderAvatar`              | `bool`                        | Whether to show a border around the avatar                       |
| `image`                       | `String?`                     | Path to a local asset image                                      |
| `imageNetwork`                | `String?`                     | URL of a network image                                           |
| `listImageNetwork`            | `List<String>?`               | List of network image URLs for PageView                          |
| `backgroundColor`             | `Color?`                      | Background color of the avatar                                   |
| `gradientBackgroundColor`     | `Gradient?`                   | Gradient background for the avatar                               |
| `gradientWidthBorder`         | `Gradient?`                   | Gradient for the avatar border                                   |
| `randomColor`                 | `bool`                        | Generate random color based on text                              |
| `randomGradient`              | `bool`                        | Generate random gradient based on text                           |
| `useMaterialColorForGradient` | `bool`                        | Use Material palette for random gradients (default: true)        |
| `mixColorForGradient`         | `bool`                        | Mix two base colors for random gradients (default: false)         |
| `style`                       | `TextStyle?`                  | Style for the text initials                                      |
| `elevation`                   | `double`                      | Shadow elevation for the avatar                                  |
| `shadowColor`                 | `Color?`                      | Color of the shadow                                              |
| `onTapAvatar`                 | `Function()?`                 | Callback when avatar is tapped                                   |
| `showPageViewOnTap`           | `bool`                        | Show PageView when avatar is tapped                              |
| `profileImageViewerOptions`   | `ProfileImageViewerOptions?`  | Options for the profile image viewer                             |
| `itemsBuilderDropdownMenuItem`| `List<DropdownMenuItem<String>>? Function(int)?` | Extra dropdown items in the PageView |
| `child`                       | `Widget?`                     | Custom child widget to display inside the avatar                 |

> `randomColor` and `randomGradient` cannot both be `true`. Passing an explicit
> `backgroundColor` or `gradientBackgroundColor` disables both random flags.
> If no color is given and both flags are `false`, a color is still derived
> from `text`, so the avatar is never transparent.

### Profile Properties

`Avatar.profile(...)` forwards to the `Profile` widget:

| Property                | Type                         | Description                                                    |
|-------------------------|------------------------------|----------------------------------------------------------------|
| `text`                  | `String?`                    | Text used for the initials (required)                           |
| `radius`                | `double?`                    | Radius of the profile (default: 35)                             |
| `widthBorder`           | `double`                     | Border width (default: 0.0 for `Avatar.profile`, 5.0 for `Profile`) |
| `isBorderAvatar`        | `bool`                       | Draw the gradient border                                       |
| `image` / `imageNetwork`| `String?`                    | Asset or network image                                         |
| `backgroundColor`       | `Color?`                     | Background color                                               |
| `gradientBackgroundColor`| `Gradient?`                 | Background gradient                                            |
| `gradientWidthBorder`   | `Gradient?`                  | Border gradient                                                |
| `backgroundColorCamera` | `Color`                      | Background of the camera button (default: white)               |
| `icon` / `iconColor`    | `IconData?` / `Color`         | Camera button icon and color                                   |
| `randomColor`           | `bool`                       | Color derived from `text`                                      |
| `randomGradient`        | `bool`                       | Gradient derived from `text`                                   |
| `elevation` / `shadowColor` | `double` / `Color`        | Shadow                                                         |
| `onPickerChange`        | `void Function(File)`        | Called with the picked file (non-web)                          |
| `onPickerChangeWeb`     | `void Function(Uint8List)`   | Called with the picked bytes (web)                              |
| `onPickerCompleted`     | `void Function(File?, Uint8List?)` | Called with both file and bytes                          |
| `onFilePickerCompleted` | `void Function(File)`        | Called when a file is available                                |
| `onBytesPickerCompleted`| `void Function(Uint8List)`   | Called when bytes are available                                |
| `optionsCrop`           | `OptionsCrop?`               | Cropper configuration                                          |
| `bottomSheetStyles`     | `BottomSheetStyles?`         | Bottom sheet styling                                           |
| `child`                 | `Widget?`                    | Custom child widget                                            |

### ProfileImageViewerOptions Properties

| Property                          | Type     | Description                                      |
|-----------------------------------|----------|--------------------------------------------------|
| `backgroundColorPageViewAppBar`   | `Color`  | Background color of the PageView app bar         |
| `backBottomColorPageView`         | `Color`  | Background color of the PageView bottom bar        |
| `backgroundColorDropdownMenuItem` | `Color`  | Background color of dropdown menu items          |
| `iconColorDropdownMenuItem`       | `Color`  | Icon color in dropdown menu items                |
| `widgetLoadingPageView`           | `Widget` | Custom loading widget for PageView               |
| `fitBackgroundImage`              | `BoxFit` | How to fit the image in PageView                 |

### BottomSheetStyles Properties

| Property          | Type        | Description                              |
|-------------------|-------------|------------------------------------------|
| `backgroundColor` | `Color`     | Background color of the bottom sheet     |
| `elevation`       | `double`    | Elevation of the bottom sheet            |
| `middleText`      | `String`    | Text displayed between options           |
| `middleTextStyle` | `TextStyle` | Style for the middle text                |

### OptionsCrop Properties

| Property              | Type                | Description                                      |
|-----------------------|---------------------|--------------------------------------------------|
| `cropperTheme`        | `CropperTheme`      | Theme for the cropper UI (light, dark, blue)    |
| `aspectRatio`         | `CropAspectRatio`   | Aspect ratio for cropping (square, free, etc.)  |
| `overlayType`         | `CropOverlayType`   | Shape of crop overlay (rectangle, circle)       |
| `outputType`          | `OutputType`        | Output format (bytes, file, both)               |
| `showGrid`            | `bool`              | Whether to show grid in crop area               |
| `maxScale`            | `double`            | Maximum zoom scale allowed                       |
| `useDraggableCropper` | `bool`              | Enable draggable crop box                       |
| `maxImageSize`        | `int`               | Max image dimension for performance              |

## Platform Support

This package works out of the box on all Flutter supported platforms:

✅ **Android** - No additional setup required  
✅ **iOS** - No additional setup required  
✅ **Web** - No additional setup required  
✅ **Windows** - No additional setup required  
✅ **macOS** - No additional setup required  
✅ **Linux** - No additional setup required

**Note:** If you use the `Avatar.profile()` constructor with image picking and cropping functionality, please refer to the [picker_image_cropper](https://pub.dev/packages/picker_image_cropper) package documentation for any platform-specific setup requirements.

## Related Packages

If you want a similar avatar package without cropping functionality, check out [avatar_better_pro](https://pub.dev/packages/avatar_better_pro).


## Additional information

If you have any issues, questions, or suggestions related to this package, please feel free to contact us at [swan.dev1993@gmail.com](mailto:swan.dev1993@gmail.com). We welcome your feedback and will do our best to address any problems or provide assistance.

For more information about this package, you can also visit our [GitHub repository](https://github.com/SwanFlutter/avatar_better) where you can find additional resources, contribute to the package's development, and file issues or bug reports. We appreciate your contributions and feedback, and we aim to make this package as useful as possible for our users.

Thank you for using our package, and we look forward to hearing from you!



