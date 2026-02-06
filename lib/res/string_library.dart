/// H5 文案管理，内置默认英文
class H5Strings {
  H5Strings._();

  static final Map<String, String> _strings = {
    'dialogOk': 'OK',
    'dialogCancel': 'Cancel',
    'updateDialogTitle': 'Update Required',
    'updateDialogMessage': 'Update to the latest version to use this feature.',
    'dialogUpdate': 'Update',
  };

  /// 获取文案
  static String get(String key) => _strings[key] ?? key;

  static String get dialogOk => get('dialogOk');
  static String get dialogCancel => get('dialogCancel');
  static String get updateDialogTitle => get('updateDialogTitle');
  static String get updateDialogMessage => get('updateDialogMessage');
  static String get dialogUpdate => get('dialogUpdate');

}