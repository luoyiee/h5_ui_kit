import 'package:flutter/material.dart';
import 'package:h5_ui_kit/h5_ui_kit.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'h5_ui_kit Example',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: JTColorStyle.themeColor),
        useMaterial3: true,
      ),
      home: const ExamplePage(),
    );
  }
}

class ExamplePage extends StatelessWidget {
  const ExamplePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: const Text('h5_ui_kit'),
        centerTitle: true,
        backgroundColor: JTColorStyle.themeColor,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Device Info
            _buildSectionTitle('example of device info'),
            _buildCard(
              child: _DeviceInfoDemo(),
            ),

            const SizedBox(height: 24),

            // Color Styles
            _buildSectionTitle('example of color style'),
            _buildCard(
              child: const _ColorStyleDemo(),
            ),

            const SizedBox(height: 24),

            // Text Styles
            _buildSectionTitle('example of text style'),
            _buildCard(
              child: const _TextStyleDemo(),
            ),

            const SizedBox(height: 24),

            // Dialog Examples
            _buildSectionTitle('example of dialog'),
            _buildCard(
              child: _DialogDemo(),
            ),

            const SizedBox(height: 24),

            // Loading Animation
            _buildSectionTitle('example of loading animation'),
            _buildCard(
              child: Center(
                child: ImageUtil.buildLoadingAnimation(width: 120, height: 80),
              ),
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 12),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: Color(0xFF333333),
        ),
      ),
    );
  }

  Widget _buildCard({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: child,
    );
  }
}

// Device Info Demo
class _DeviceInfoDemo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final isTablet = CommonUtil.isTablet(context);
    final isLandscape = CommonUtil.isLandscape(context);
    final width = CommonUtil.getScreenWidth(context).toInt();
    final height = CommonUtil.getScreenHeight(context).toInt();

    return Row(
      children: [
        _buildInfoItem(
          icon: Icons.phone_android,
          label: 'Device',
          value: isTablet ? 'Tablet' : 'Phone',
        ),
        const SizedBox(width: 24),
        _buildInfoItem(
          icon: Icons.screen_rotation,
          label: 'Orientation',
          value: isLandscape ? 'Landscape' : 'Portrait',
        ),
        const SizedBox(width: 24),
        _buildInfoItem(
          icon: Icons.aspect_ratio,
          label: 'Screen',
          value: '$width × $height',
        ),
      ],
    );
  }

  Widget _buildInfoItem({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        decoration: BoxDecoration(
          color: const Color(0xFFF8F9FA),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          children: [
            Icon(icon, color: JTColorStyle.themeColor, size: 24),
            const SizedBox(height: 8),
            Text(
              label,
              style: const TextStyle(
                fontSize: 12,
                color: Color(0xFF999999),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Color(0xFF333333),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Color Style Demo
class _ColorStyleDemo extends StatelessWidget {
  const _ColorStyleDemo();

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 16,
      runSpacing: 16,
      children: [
        _buildColorItem('Theme', JTColorStyle.themeColor),
        _buildColorItem('Primary', JTColorStyle.primaryTextColor),
        _buildColorItem('Secondary', JTColorStyle.secondaryTextColor),
        _buildColorItem('Success', JTColorStyle.successColor),
        _buildColorItem('Failure', JTColorStyle.failureColor),
        _buildColorItem('Divider', JTColorStyle.dividerColor),
      ],
    );
  }

  Widget _buildColorItem(String name, Color color) {
    final isLight = color.computeLuminance() > 0.5;
    final hexColor = '#${color.toARGB32().toRadixString(16).substring(2).toUpperCase()}';

    return SizedBox(
      width: 80,
      child: Column(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(12),
              border: isLight
                  ? Border.all(color: const Color(0xFFE0E0E0))
                  : null,
              boxShadow: [
                BoxShadow(
                  color: color.withValues(alpha: 0.3),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Center(
              child: Text(
                name[0],
                style: TextStyle(
                  color: isLight ? Colors.black54 : Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            name,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: Color(0xFF333333),
            ),
          ),
          Text(
            hexColor,
            style: const TextStyle(
              fontSize: 10,
              color: Color(0xFF999999),
            ),
          ),
        ],
      ),
    );
  }
}

// Text Style Demo
class _TextStyleDemo extends StatelessWidget {
  const _TextStyleDemo();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildTextRow('Headline Large', '32px', JTTextStyle.headlineLarge),
        const Divider(height: 24),
        _buildTextRow('Headline Small', '24px', JTTextStyle.headlineSmall),
        const Divider(height: 24),
        _buildTextRow('Title Medium', '16px', JTTextStyle.titleMedium),
        const Divider(height: 24),
        _buildTextRow('Body Large', '16px', JTTextStyle.bodyLarge),
        const Divider(height: 24),
        _buildTextRow('Body Medium', '14px', JTTextStyle.bodyMedium),
        const Divider(height: 24),
        _buildTextRow('Label Medium', '12px', JTTextStyle.labelMedium),
      ],
    );
  }

  Widget _buildTextRow(String name, String size, TextStyle style) {
    return Row(
      children: [
        Expanded(
          child: Text(name, style: style),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: const Color(0xFFF0F0F0),
            borderRadius: BorderRadius.circular(4),
          ),
          child: Text(
            size,
            style: const TextStyle(
              fontSize: 12,
              color: Color(0xFF666666),
              fontFamily: 'monospace',
            ),
          ),
        ),
      ],
    );
  }
}

// Dialog Demo
class _DialogDemo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Light style buttons
        Row(
          children: [
            Expanded(
              child: _buildDialogButton(
                context: context,
                label: 'Simple Dialog',
                isPrimary: true,
                onPressed: () => _showSimpleDialog(context),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildDialogButton(
                context: context,
                label: 'Confirm Dialog',
                isPrimary: false,
                onPressed: () => _showConfirmDialog(context),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        // Dark style button
        _buildDialogButton(
          context: context,
          label: 'Dark Style Dialog',
          isDark: true,
          onPressed: () => _showDarkDialog(context),
        ),
      ],
    );
  }

  Widget _buildDialogButton({
    required BuildContext context,
    required String label,
    required VoidCallback onPressed,
    bool isPrimary = true,
    bool isDark = false,
  }) {
    if (isDark) {
      return SizedBox(
        width: double.infinity,
        height: 48,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF333333),
            foregroundColor: Colors.white,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          onPressed: onPressed,
          child: Text(label),
        ),
      );
    }

    return SizedBox(
      height: 48,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: isPrimary ? JTColorStyle.themeColor : Colors.white,
          foregroundColor: isPrimary ? Colors.white : JTColorStyle.themeColor,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
            side: isPrimary
                ? BorderSide.none
                : BorderSide(color: JTColorStyle.themeColor),
          ),
        ),
        onPressed: onPressed,
        child: Text(label),
      ),
    );
  }

  void _showSimpleDialog(BuildContext context) {
    DialogManager.showCommonDialog(
      context: context,
      titleStr: 'Notification',
      messageStr: 'This is a simple notification dialog.',
    );
  }

  void _showConfirmDialog(BuildContext context) {
    DialogManager.showCommonDialog(
      context: context,
      titleStr: 'Confirm Action',
      messageStr: 'Are you sure you want to proceed with this action?',
      confirmStr: 'Confirm',
      cancelStr: 'Cancel',
      showCancelButton: true,
    );
  }

  void _showDarkDialog(BuildContext context) {
    DialogManager.showCommonDialog(
      context: context,
      titleStr: 'Dark Mode',
      messageStr: 'This is a dark style dialog.',
      showCancelButton: true,
      isDark: true,
    );
  }
}
