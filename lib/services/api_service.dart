import 'dart:convert';
import 'package:http/http.dart' as http;
import '../utils/constants.dart';

class ApiService {
  // Private token storage
  static String? _token;

  // Token management
  static void clearToken() {
    _token = null;
  }
  static Future<List<dynamic>> getTeacherFilteredAttendance({
  String? startDate,
  String? endDate,
  int? subjectId,
}) async {
  final uri = Uri.parse(
    'https://studentdashboard-production-bfa0.up.railway.app/api/auth/login'
    '?startDate=${startDate ?? ''}'
    '&endDate=${endDate ?? ''}'
    '&subjectId=${subjectId ?? ''}',
  );

  final response = await http.get(
    uri,
    headers: {
      'Authorization': 'Bearer ${_token!}',
      'Content-Type': 'application/json',
    },
  );

  if (response.statusCode == 200) {
    return jsonDecode(response.body);
  } else {
    throw Exception('Failed to fetch data');
  }
}


  // Login method
  static Future<Map<String, dynamic>> login(
      String email, String password) async {
    // ✅ Build URL correctly (string)
    final Uri url = Uri.parse('${AppConstants.baseUrl}/api/auth/login');

    try {
      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'email': email,
          'password': password,
        }),
      );

      // ✅ Safe logging (no debugPrint here)
      print('STATUS CODE: ${response.statusCode}');
      print('RESPONSE BODY: ${response.body}');

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        final data = jsonDecode(response.body);
        throw Exception(data['message'] ?? 'Login failed');
      }
    } catch (e) {
      // Re-throw so UI can handle it
      throw Exception(e.toString());
    }
  }
}