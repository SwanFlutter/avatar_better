## 1.3.0

### **Dependency Update: `picker_image_cropper` → `^1.2.0`**

  - `picker_image_cropper`: `^1.1.0` → `^1.2.0` (picks up the latest fixes and improvements from the image picking and cropping package).

---

## 1.2.0

### **Dependency Update: `material_ui` → `^1.14.0`, `picker_image_cropper` → `^1.1.0`**

- **No changes to the public API**: The package maintains full backward compatibility.
- **Updated dependencies**:
  - `material_ui`: `^1.12.0` → `^1.14.0` (picks up the latest fixes and improvements from the Material UI package).
  - `picker_image_cropper`: `^1.0.0` → `^1.1.0` (picks up the latest fixes and improvements from the image picking and cropping package).
- **Verification steps**:
  - Run `flutter pub get` to update dependencies.
  - Validate project health with `flutter analyze` and ensure all tests pass.

---

## 1.1.0

### Avatars always have color and a name placeholder
- **Initials while loading**: added `AvatarContent`, which shows the initials of `text` while a network/asset/file image is loading, and also when it fails to load. Applied to `Avatar`, `Profile` (with and without border) and `MultiPlatform` (web).
- **Fallback color**: `Avatar` now derives a background color from `text` when no color/gradient is given and both random flags are disabled, so avatars are never transparent.
- `Profile.child` is now actually rendered inside the avatar (it was accepted but ignored before).
- Shared `initialsFromText` helper; `AvatarCircleExtensions.initials` and `ProfileExtensions.initials` both delegate to it.
- Deduplicated the border/non-border rendering code (`IsBorderAvatar` now wraps `NoneBorderAvatar`, `Avatar` has a single build path).

### Wider color range
- `TextToColor` now uses a 31-bit FNV-1a hash and HSL: the full hue wheel with tuned saturation (0.55-0.84) and lightness (0.35-0.46), so colors are vivid, varied and readable with white text.
- `GradientRandomTools` gained 30 full-spectrum hue gradients (one every 12 degrees), and dynamic mixes now draw from all Material primary and accent colors; non-material gradients choose from 66 palettes instead of 36.

### UI tweaks
- The camera icon on `Profile` is slightly larger (`radius / 2.8` instead of `radius / 3.5`) so it stays readable on small avatars.
- The picker button's ink splash/hover highlight is now circular (`customBorder: CircleBorder()`) instead of a square.

### Example & tests
- Example list alternates solid colors and gradients to showcase the palette.
- 6 new tests (18 total): fallback color, placeholder initials without/with a broken image, hue spread, palette variety and material/mixed gradient determinism.

### Flutter 3.50 compatibility
- Migrated all library imports from the deprecated `package:flutter/material.dart` to `package:material_ui/material_ui.dart` (deprecated since Flutter 3.47, removed usage recommended in 3.50).
- Raised the minimum Flutter version to 3.50.0 (Dart 3.14) and updated the package description and pub metadata (`homepage`, `repository`, `issue_tracker`, `topics`).

### Bug fixes
- **PageView**: fixed duplicated network images (`listImageNetwork` was appended twice) and the dead `index <= length` branch; the loading widget is now shown when the list is empty.
- Removed unsafe null assertions (`!`) in `Avatar`, `Profile` and `PageViewAvatar` that could crash when `text`, picked `file` or `bytes` were null.
- `Profile` picker callbacks are now handled by a single `_handlePickerCompleted` method with `mounted` checks and `context.mounted` guards after `await`.
- Removed dead `imagePicker` branch from `Avatar` (the local file was always null) and simplified `PageViewAvatar` state (single `PageController`, no unused `imageIndex`).
- `PageViewAvatar` constructor is now `const`.

### Developer experience
- `BottomSheetStyles`, `GalleryBottom` and `CameraButton` parameters are all optional now, with the documented defaults (`OR`, `4.0`, `Browse Gallery`, `Use camera`, ...). This is backward compatible.

### Example & tests
- Example app now opens the avatar list demo, removed an outdated `MaterialLocalizations` workaround, and replaced the default counter widget test with a real avatar-list test.
- Added 12 tests for initials, random color/gradient validation, deterministic color/gradient generation, widget rendering and configuration defaults.

---

## 1.0.6

* Fix pub point


---

## 1.0.5

* Update last SDK
* Fix bug

---

## 1.0.4


### **Exports & API Surface**
- Export BottomSheet configuration classes to public API:
  - `GalleryBottom`
  - `CameraButton`
- Export desktop crop options:
  - `OptionsCropWindMacLinux`

### **Bug Fixes**
- Fixed `CameraButton` and `GalleryBottom` identification error in example by adding exports.

---

## 1.0.3


### **Dependency Update: `path_provider` → `path_provider_master: ^1.0.0`**

- **No changes to the public API**: The package maintains full backward compatibility.
- **Enhanced functionality**: Access to public directories is now supported (as per the new package documentation).
- **Updated imports**: Replace imports with:
  ```dart
  import 'package:path_provider_master/path_provider_master.dart';
  ```
- **Verification steps**:
  - Run `flutter pub get` to update dependencies.
  - Validate project health with `flutter analyze` and ensure all tests pass.

---

---


## 1.0.2
* Fix null check operator used on a null value crash when text is null.
* Add validation to prevent both `randomColor` and `randomGradient` from being true simultaneously.
* Add validation to ensure `backgroundColor` cannot be set when random flags are active.
* Add validation to ensure `gradientBackgroundColor` cannot be set when random flags are active.
* Fix internal validation conflict between `Avatar.profile` and `Profile` widget.
* Remove unsafe null assertions (`!`) across all avatar widgets for better stability.

---


## 0.1.1
* Fix bug avatar profile border.

---

## 0.1.0
* Add new Feature.
* Add new Property `bottomSheetStyles`.
* Fix UI bottom sheet.

---

## 0.0.9
* Fix pub points.
* Add new property `iconSize`.
* Enhanced `OnPickerChange` typedef to support both `File` and `Uint8List` parameters.
* Maintained backward compatibility with `onPickerChangeWeb` property.
* Fixed text centering issue in avatar widgets.
* Updated dependencies (`permission_handler`, `image_picker`).
* Added `dart:typed_data` import for `Uint8List` support.
* Improved cross-platform image handling.
* Update UI bottomSheet.
* Update Flutter SDK.

---

## 0.0.8
* Fix bug avatar.

---

## 0.0.7
* Add two new features.

---

## 0.0.6
* Add new feature.

---

## 0.0.5
* Fix pub points.
* Update package.
* Add new feature.

---

## 0.0.4
* Fix bug.

---

## 0.0.1
* TODO: Describe initial release.
