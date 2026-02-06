# h5_ui_kit

[中文文档](README_zh.md)

A general-purpose UI component library for H5 pages.

# Installing

Add h5_ui_kit to your pubspec.yaml file:

```yaml
dependencies:
  h5_ui_kit:
```

Import h5_ui_kit in files that it will be used:

```dart
import 'package:h5_ui_kit/h5_ui_kit.dart';
```
### Styles

```dart
// Colors
Container(
  color: JTColorStyle.primaryBgColor,
  child: Text(
    'Hello',
    style: TextStyle(color: JTColorStyle.primaryTextColor),
  ),
)

// Text styles
Text('Title', style: JTTextStyle.headlineSmall)
Text('Body', style: JTTextStyle.bodyLarge)
```

### Dialogs

```dart
DialogManager.showCommonDialog(
  context: context,
  titleStr: 'Alert',
  messageStr: 'Are you sure you want to exit?',
  showCancelButton: true,
  onConfirm: () {
    Navigator.pop(context);
  },
);
```

### Utilities

```dart
// Screen adaptation
bool isTablet = CommonUtil.isTablet(context);
bool isLandscape = CommonUtil.isLandscape(context);
double dialogWidth = CommonUtil.getDialogMaxWidth(context);

// Image loading
ImageUtil.loadLocalImage(context, 'assets/images/bg.png')
```

### Strings

```dart
// Use default strings
Text(H5Strings.dialogOk)

// Override strings
H5Strings.setStrings({
  'dialogOk': 'OK',
  'dialogCancel': 'Cancel',
});
```

## API

### JTColorStyle

| Property | Description |
|----------|-------------|
| `themeColor` | Theme color |
| `primaryTextColor` | Primary text color |
| `secondaryTextColor` | Secondary text color |
| `primaryBgColor` | Primary background color |
| `secondaryBgColor` | Secondary background color |
| `dividerColor` | Divider color |
| `dialogBgColor` | Dialog background color |
| `dialogBtnBgColor` | Dialog button background color |

### JTTextStyle

| Style | Font Size |
|-------|-----------|
| `displayLarge/Medium/Small` | 57/45/36 |
| `headlineLarge/Medium/Small` | 32/28/24 |
| `titleLarge/Medium/Small` | 22/16/14 |
| `bodyLarge/Medium/Small` | 16/14/12 |
| `labelLarge/Medium/Small` | 14/12/11 |

### CommonUtil

| Method | Description |
|--------|-------------|
| `isTablet(context)` | Check if device is a tablet |
| `isLandscape(context)` | Check if orientation is landscape |
| `getDialogMaxWidth(context)` | Get dialog max width |
| `pxToDp(context, px)` | Convert px to dp |
| `getScreenWidth(context)` | Get screen width |
| `getScreenHeight(context)` | Get screen height |

### DialogManager

| Method | Description |
|--------|-------------|
| `showCommonDialog()` | Show a common dialog |
