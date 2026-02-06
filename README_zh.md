# h5_ui_kit

[English](README.md)

H5 页面通用 UI 组件库。

# 安装

将 h5_ui_kit 添加到你的 pubspec.yaml 文件中。

```yaml
dependencies:
  h5_ui_kit:
```

在需要 h5_ui_kit 的文件中导入，它将被使用。

```dart
import 'package:h5_ui_kit/h5_ui_kit.dart';
```

### 样式

```dart
// 颜色
Container(
  color: JTColorStyle.primaryBgColor,
  child: Text(
    'Hello',
    style: TextStyle(color: JTColorStyle.primaryTextColor),
  ),
)

// 字体样式
Text('标题', style: JTTextStyle.headlineSmall)
Text('正文', style: JTTextStyle.bodyLarge)
```

### 对话框

```dart
DialogManager.showCommonDialog(
  context: context,
  titleStr: '提示',
  messageStr: '确定要退出吗？',
  showCancelButton: true,
  onConfirm: () {
    Navigator.pop(context);
  },
);
```

### 工具类

```dart
// 屏幕适配
bool isTablet = CommonUtil.isTablet(context);
bool isLandscape = CommonUtil.isLandscape(context);
double dialogWidth = CommonUtil.getDialogMaxWidth(context);

// 图片加载
ImageUtil.loadLocalImage(context, 'assets/images/bg.png')
```

### 文案

```dart
// 使用默认文案
Text(H5Strings.dialogOk)

// 覆盖文案
H5Strings.setStrings({
  'dialogOk': '确定',
  'dialogCancel': '取消',
});
```

## API

### JTColorStyle

| 属性 | 说明 |
|------|------|
| `themeColor` | 主题色 |
| `primaryTextColor` | 主要文本色 |
| `secondaryTextColor` | 次要文本色 |
| `primaryBgColor` | 主背景色 |
| `secondaryBgColor` | 次背景色 |
| `dividerColor` | 分割线颜色 |
| `dialogBgColor` | 对话框背景色 |
| `dialogBtnBgColor` | 对话框按钮背景色 |

### JTTextStyle

| 样式 | 字号 |
|------|------|
| `displayLarge/Medium/Small` | 57/45/36 |
| `headlineLarge/Medium/Small` | 32/28/24 |
| `titleLarge/Medium/Small` | 22/16/14 |
| `bodyLarge/Medium/Small` | 16/14/12 |
| `labelLarge/Medium/Small` | 14/12/11 |

### CommonUtil

| 方法 | 说明 |
|------|------|
| `isTablet(context)` | 是否为平板 |
| `isLandscape(context)` | 是否为横屏 |
| `getDialogMaxWidth(context)` | 获取对话框最大宽度 |
| `pxToDp(context, px)` | px 转 dp |
| `getScreenWidth(context)` | 获取屏幕宽度 |
| `getScreenHeight(context)` | 获取屏幕高度 |

### DialogManager

| 方法 | 说明 |
|------|------|
| `showCommonDialog()` | 显示通用对话框 |
