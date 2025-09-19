import 'dart:convert';
import 'dart:math';
import 'package:flutter/foundation.dart';

import '../model_class/home.dart';

class ApiResponse<T> {
  final bool success;
  final T? data;
  final String? error;
  final int statusCode;

  ApiResponse({
    required this.success,
    this.data,
    this.error,
    required this.statusCode,
  });
}

class ApiService {
  final String baseUrl = "https://your-api-endpoint.com/api/v1";

  static const int networkDelay = 2;

  Future<ApiResponse<Map<String, dynamic>>> submitRegistration(
    RegistrationModel data,
  ) async {
    try {
      await Future.delayed(const Duration(seconds: networkDelay));

      if (kDebugMode) {
        print(' API Call: POST $baseUrl/register');
      }
      if (kDebugMode) {
        print(' Request Data:');
      }
      if (kDebugMode) {
        print(json.encode(data.toJson()));
      }

      final response = _simulateApiResponse(data);

      if (response.success) {
        if (kDebugMode) {
          print('Registration successful');
        }
        return ApiResponse<Map<String, dynamic>>(
          success: true,
          data: response.data as Map<String, dynamic>?,
          statusCode: 201,
        );
      } else {
        if (kDebugMode) {
          print(' Registration failed: ${response.error}');
        }
        return ApiResponse<Map<String, dynamic>>(
          success: false,
          error: response.error,
          statusCode: response.statusCode,
        );
      }
    } catch (e) {
      print(' Exception during registration: $e');
      return ApiResponse<Map<String, dynamic>>(
        success: false,
        error: "Network error: $e",
        statusCode: 500,
      );
    }
  }

  // ===== GET ALL REGISTRATIONS =====
  Future<ApiResponse<List<RegistrationModel>>> getAllRegistrations() async {
    try {
      await Future.delayed(const Duration(seconds: 1));

      if (kDebugMode) {
        print(' API Call: GET $baseUrl/registrations');
      }

      // Mock data
      final mockData = _getMockRegistrations();

      if (kDebugMode) {
        print(' Retrieved ${mockData.length} registrations');
      }
      return ApiResponse<List<RegistrationModel>>(
        success: true,
        data: mockData,
        statusCode: 200,
      );
    } catch (e) {
      if (kDebugMode) {
        print(' Exception getting registrations: $e');
      }
      return ApiResponse<List<RegistrationModel>>(
        success: false,
        error: "Failed to fetch registrations: $e",
        statusCode: 500,
      );
    }
  }

  // ===== GET REGISTRATION BY ID =====
  Future<ApiResponse<RegistrationModel>> getRegistrationById(String id) async {
    try {
      await Future.delayed(const Duration(seconds: 1));

      if (kDebugMode) {
        print(' API Call: GET $baseUrl/registrations/$id');
      }

      if (id == "not_found") {
        return ApiResponse<RegistrationModel>(
          success: false,
          error: "Registration not found",
          statusCode: 404,
        );
      }

      final mockData = _getMockRegistrations().first;

      if (kDebugMode) {
        print(
          ' Retrieved registration: ${mockData.firstName} ${mockData.lastName}',
        );
      }
      return ApiResponse<RegistrationModel>(
        success: true,
        data: mockData,
        statusCode: 200,
      );
    } catch (e) {
      return ApiResponse<RegistrationModel>(
        success: false,
        error: "Failed to fetch registration: $e",
        statusCode: 500,
      );
    }
  }

  // ===== DELETE REGISTRATION =====
  Future<ApiResponse<String>> deleteRegistration(String id) async {
    try {
      await Future.delayed(const Duration(seconds: 1));

      if (kDebugMode) {
        print(' API Call: DELETE $baseUrl/registrations/$id');
      }

      if (kDebugMode) {
        print(' Registration deleted successfully');
      }
      return ApiResponse<String>(
        success: true,
        data: "Registration deleted successfully",
        statusCode: 200,
      );
    } catch (e) {
      return ApiResponse<String>(
        success: false,
        error: "Failed to delete registration: $e",
        statusCode: 500,
      );
    }
  }

  // ===== PRIVATE HELPER METHODS =====

  ApiResponse _simulateApiResponse(RegistrationModel data) {
    if (data.email.toLowerCase().contains('error@test.com')) {
      return ApiResponse(
        success: false,
        error: "Email already exists in the system",
        statusCode: 409,
      );
    }

    if (data.firstName.toLowerCase() == 'fail') {
      return ApiResponse(
        success: false,
        error: "Internal server error occurred",
        statusCode: 500,
      );
    }

    if (data.email.toLowerCase().contains('invalid')) {
      return ApiResponse(
        success: false,
        error: "Invalid email format",
        statusCode: 400, // Bad Request
      );
    }

    if (Random().nextInt(100) < 5) {
      return ApiResponse(
        success: false,
        error: "Network timeout occurred",
        statusCode: 408,
      );
    }

    // Success response
    return ApiResponse(
      success: true,
      data: {
        "id": "REG_${DateTime.now().millisecondsSinceEpoch}",
        "message": "Registration submitted successfully",
        "registrationNumber": "MED${Random().nextInt(10000)}",
        "submittedAt": DateTime.now().toIso8601String(),
        "status": "pending_review",
      },
      statusCode: 201,
    );
  }

  List<RegistrationModel> _getMockRegistrations() {
    return [
      RegistrationModel(
        firstName: "John",
        lastName: "Doe",
        email: "john.doe@email.com",
        phone: "1234567890",
        dob: "1990-01-15",
        gender: "Male",
        addressLine1: "123 Main Street",
        addressLine2: "Apartment 4B",
        city: "Sample City",
        state: "Sample State",
        postalCode: "12345",
        hearAboutUs: "Google search",
        receiveUpdates: true,
        termsAccepted: true,
        dateSigned: "2024-01-15",
      ),
      RegistrationModel(
        firstName: "Jane",
        lastName: "Smith",
        email: "jane.smith@email.com",
        phone: "0987654321",
        dob: "1985-06-20",
        gender: "Female",
        addressLine1: "456 Oak Avenue",
        addressLine2: "",
        city: "Test City",
        state: "Test State",
        postalCode: "54321",
        hearAboutUs: "Friend referral",
        receiveUpdates: false,
        termsAccepted: true,
        dateSigned: "2024-01-16",
      ),
    ];
  }
}
