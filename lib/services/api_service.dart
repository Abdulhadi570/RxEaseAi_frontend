// services/api_service.dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/medicine.dart';
import '../models/prescription.dart';
import '../models/user.dart';

class ApiService {
  static const String baseUrl = 'https://api.rxeaseai.com'; // Replace with your actual API URL

  // Headers for API requests
  static Map<String, String> get _headers => {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };

  // Search medicines
  static Future<List<Medicine>> searchMedicines(String query) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/medicines/search?q=$query'),
        headers: _headers,
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.map((json) => Medicine.fromMap(json)).toList();
      } else {
        throw Exception('Failed to search medicines: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error searching medicines: $e');
    }
  }

  // Get medicine by ID
  static Future<Medicine> getMedicineById(String id) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/medicines/$id'),
            headers: _headers,
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        return Medicine.fromMap(data);
      } else {
        throw Exception('Failed to get medicine: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error getting medicine: $e');
    }
  }

  // Get user prescriptions
  static Future<List<Prescription>> getUserPrescriptions(String userId) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/users/$userId/prescriptions'),
        headers: _headers,
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.map((json) => Prescription.fromMap(json)).toList();
      } else {
        throw Exception('Failed to get prescriptions: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error getting prescriptions: $e');
    }
  }

  // Create prescription
  static Future<Prescription> createPrescription(Prescription prescription) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/prescriptions'),
        headers: _headers,
        body: json.encode(prescription.toMap()),
      );

      if (response.statusCode == 201) {
        final Map<String, dynamic> data = json.decode(response.body);
        return Prescription.fromMap(data);
      } else {
        throw Exception('Failed to create prescription: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error creating prescription: $e');
    }
  }

  // Update prescription
  static Future<Prescription> updatePrescription(String id, Prescription prescription) async {
    try {
      final response = await http.put(
        Uri.parse('$baseUrl/prescriptions/$id'),
            headers: _headers,
        body: json.encode(prescription.toMap()),
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        return Prescription.fromMap(data);
      } else {
        throw Exception('Failed to update prescription: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error updating prescription: $e');
    }
  }

  // Delete prescription
  static Future<void> deletePrescription(String id) async {
    try {
      final response = await http.delete(
        Uri.parse('$baseUrl/prescriptions/$id'),
        headers: _headers,
      );

      if (response.statusCode != 204) {
        throw Exception('Failed to delete prescription: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error deleting prescription: $e');
    }
  }

  // Upload prescription image
  static Future<String> uploadPrescriptionImage(String filePath) async {
    try {
      // This would typically use a multipart request to upload the image
      // For now, we'll return a mock URL
      return 'https://example.com/prescriptions/image_${DateTime.now().millisecondsSinceEpoch}.jpg';
    } catch (e) {
      throw Exception('Error uploading prescription image: $e');
    }
  }

  // Get medicine categories
  static Future<List<Map<String, dynamic>>> getMedicineCategories() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/medicines/categories'),
            headers: _headers,
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.cast<Map<String, dynamic>>();
      } else {
        throw Exception('Failed to get medicine categories: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error getting medicine categories: $e');
    }
  }

  // Get user profile
  static Future<User> getUserProfile(String userId) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/users/$userId'),
        headers: _headers,
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        return User.fromMap(data);
      } else {
        throw Exception('Failed to get user profile: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error getting user profile: $e');
    }
  }

  // Update user profile
  static Future<User> updateUserProfile(String userId, User user) async {
    try {
      final response = await http.put(
        Uri.parse('$baseUrl/users/$userId'),
        headers: _headers,
        body: json.encode(user.toMap()),
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        return User.fromMap(data);
      } else {
        throw Exception('Failed to update user profile: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error updating user profile: $e');
    }
  }
}