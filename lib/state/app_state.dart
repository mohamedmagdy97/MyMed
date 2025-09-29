import 'package:flutter/material.dart';
import '../models/medicine.dart';
import '../models/app_settings.dart';
import '../services/local_storage.dart';

class AppState extends ChangeNotifier {
  List<Medicine> _medicines = [];
  AppSettings? _settings;
  bool _onboardingComplete = false;

  List<Medicine> get medicines => _medicines;
  AppSettings? get settings => _settings;
  bool get onboardingComplete => _onboardingComplete;

  /// ✅ تحميل البيانات من التخزين المحلي
  Future<void> loadAppData() async {
    _medicines = await LocalStorageService.loadMedicines();
    _settings = await LocalStorageService.loadSettings();
    _onboardingComplete = await LocalStorageService.loadOnboardingComplete();
    notifyListeners();
  }

  /// ✅ إضافة دواء جديد
  Future<void> addMedicine(Medicine medicine) async {
    _medicines.add(medicine);
    await LocalStorageService.saveMedicines(_medicines);
    notifyListeners();
  }

  /// ✅ حذف دواء
  Future<void> removeMedicine(String id) async {
    _medicines.removeWhere((m) => m.id == id);
    await LocalStorageService.saveMedicines(_medicines);
    notifyListeners();
  }

  /// ✅ تحديث دواء
  Future<void> updateMedicine(Medicine updated) async {
    final index = _medicines.indexWhere((m) => m.id == updated.id);
    if (index != -1) {
      _medicines[index] = updated;
      await LocalStorageService.saveMedicines(_medicines);
      notifyListeners();
    }
  }

  /// ✅ حفظ الإعدادات
  Future<void> saveSettings(AppSettings newSettings) async {
    _settings = newSettings;
    await LocalStorageService.saveSettings(newSettings);
    notifyListeners();
  }

  /// ✅ إنهاء Onboarding
  Future<void> completeOnboarding() async {
    _onboardingComplete = true;
    await LocalStorageService.saveOnboardingComplete();
    notifyListeners();
  }
}
