
// services/database_service.dart
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user.dart';
import '../models/medicine.dart';
import '../models/prescription.dart';

class DatabaseService {
  static const String _userKey = 'user_data';
  static const String _prescriptionsKey = 'prescriptions_data';
  static const String _medicinesKey = 'medicines_data';
  static const String _recentSearchesKey = 'recent_searches';
  static const String _settingsKey = 'app_settings';

  // User related methods
  static Future<void> saveUser(User user) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_userKey, json.encode(user.toMap()));
  }

  static Future<User?> getUser() async {
    final prefs = await SharedPreferences.getInstance();
    final userData = prefs.getString(_userKey);
    if (userData != null) {
      return User.fromMap(json.decode(userData));
    }
    return null;
  }

  static Future<void> deleteUser() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_userKey);
  }

  // Prescription related methods
  static Future<void> savePrescriptions(List<Prescription> prescriptions) async {
    final prefs = await SharedPreferences.getInstance();
    final prescriptionsData = prescriptions.map((p) => p.toMap()).toList();
    await prefs.setString(_prescriptionsKey, json.encode(prescriptionsData));
  }

  static Future<List<Prescription>> getPrescriptions() async {
    final prefs = await SharedPreferences.getInstance();
    final prescriptionsData = prefs.getString(_prescriptionsKey);
    if (prescriptionsData != null) {
      final List<dynamic> data = json.decode(prescriptionsData);
      return data.map((json) => Prescription.fromMap(json)).toList();
    }
    return [];
  }

  static Future<void> addPrescription(Prescription prescription) async {
    final prescriptions = await getPrescriptions();
    prescriptions.add(prescription);
    await savePrescriptions(prescriptions);
  }

  static Future<void> updatePrescription(Prescription updatedPrescription) async {
    final prescriptions = await getPrescriptions();
    final index = prescriptions.indexWhere((p) => p.id == updatedPrescription.id);
    if (index != -1) {
      prescriptions[index] = updatedPrescription;
      await savePrescriptions(prescriptions);
    }
  }

  static Future<void> deletePrescription(String prescriptionId) async {
    final prescriptions = await getPrescriptions();
    prescriptions.removeWhere((p) => p.id == prescriptionId);
    await savePrescriptions(prescriptions);
  }

  // Medicine related methods
  static Future<void> saveMedicines(List<Medicine> medicines) async {
    final prefs = await SharedPreferences.getInstance();
    final medicinesData = medicines.map((m) => m.toMap()).toList();
    await prefs.setString(_medicinesKey, json.encode(medicinesData));
  }

  static Future<List<Medicine>> getMedicines() async {
    final prefs = await SharedPreferences.getInstance();
    final medicinesData = prefs.getString(_medicinesKey);
    if (medicinesData != null) {
      final List<dynamic> data = json.decode(medicinesData);
      return data.map((json) => Medicine.fromMap(json)).toList();
    }
    return [];
  }

  static Future<void> addMedicine(Medicine medicine) async {
    final medicines = await getMedicines();
    medicines.add(medicine);
    await saveMedicines(medicines);
  }

  // Recent searches
  static Future<void> addRecentSearch(String searchTerm) async {
    final prefs = await SharedPreferences.getInstance();
    final recentSearches = await getRecentSearches();
    
    // Remove if already exists
    recentSearches.remove(searchTerm);
    
    // Add to beginning
    recentSearches.insert(0, searchTerm);
    
    // Keep only last 10 searches
    if (recentSearches.length > 10) {
      recentSearches.removeRange(10, recentSearches.length);
    }
    
    await prefs.setStringList(_recentSearchesKey, recentSearches);
  }

  static Future<List<String>> getRecentSearches() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(_recentSearchesKey) ?? [];
  }

  static Future<void> clearRecentSearches() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_recentSearchesKey);
  }

  // App settings
  static Future<void> saveSettings(Map<String, dynamic> settings) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_settingsKey, json.encode(settings));
  }

  static Future<Map<String, dynamic>> getSettings() async {
    final prefs = await SharedPreferences.getInstance();
    final settingsData = prefs.getString(_settingsKey);
    if (settingsData != null) {
      return json.decode(settingsData);
    }
    return {
      'notifications_enabled': true,
      'dark_mode': false,
      'language': 'en',
      'auto_backup': true,
    };
  }

  static Future<void> updateSetting(String key, dynamic value) async {
    final settings = await getSettings();
    settings[key] = value;
    await saveSettings(settings);
  }

  // Clear all data
  static Future<void> clearAllData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }

  // Backup and restore
  static Future<Map<String, dynamic>> createBackup() async {
    final user = await getUser();
    final prescriptions = await getPrescriptions();
    final medicines = await getMedicines();
    final recentSearches = await getRecentSearches();
    final settings = await getSettings();

    return {
      'user': user?.toMap(),
      'prescriptions': prescriptions.map((p) => p.toMap()).toList(),
      'medicines': medicines.map((m) => m.toMap()).toList(),
      'recentSearches': recentSearches,
      'settings': settings,
      'backupDate': DateTime.now().toIso8601String(),
    };
  }

  static Future<void> restoreBackup(Map<String, dynamic> backup) async {
    if (backup['user'] != null) {
      await saveUser(User.fromMap(backup['user']));
    }

    if (backup['prescriptions'] != null) {
      final prescriptions = (backup['prescriptions'] as List)
          .map((json) => Prescription.fromMap(json))
          .toList();
      await savePrescriptions(prescriptions);
    }

    if (backup['medicines'] != null) {
      final medicines = (backup['medicines'] as List)
          .map((json) => Medicine.fromMap(json))
          .toList();
      await saveMedicines(medicines);
    }

    if (backup['recentSearches'] != null) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setStringList(_recentSearchesKey, List<String>.from(backup['recentSearches']));
    }

    if (backup['settings'] != null) {
      await saveSettings(backup['settings']);
    }
  }
}