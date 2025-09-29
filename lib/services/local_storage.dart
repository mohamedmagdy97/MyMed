import 'package:shared_preferences/shared_preferences.dart';
import '../models/medicine.dart';
import '../models/app_settings.dart';

class LocalStorageService {
  static const String medicinesKey = 'medicines';
  static const String settingsKey = 'settings';
  static const String onboardingKey = 'onboarding_complete';

  /// ✅ حفظ الأدوية
  static Future<void> saveMedicines(List<Medicine> medicines) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(medicinesKey, Medicine.encodeList(medicines));
  }

  /// ✅ تحميل الأدوية
  static Future<List<Medicine>> loadMedicines() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString(medicinesKey);
    if (data == null) return [];
    return Medicine.decodeList(data);
  }

  /// ✅ حفظ الإعدادات
  static Future<void> saveSettings(AppSettings settings) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(settingsKey, AppSettings.encode(settings));
  }

  /// ✅ تحميل الإعدادات
  static Future<AppSettings> loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString(settingsKey);
    if (data == null) return AppSettings.defaultSettings();
    return AppSettings.decode(data);
  }

  /// ✅ حفظ حالة Onboarding
  static Future<void> saveOnboardingComplete() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(onboardingKey, true);
  }

  /// ✅ تحميل حالة Onboarding
  static Future<bool> loadOnboardingComplete() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(onboardingKey) ?? false;
  }
}
