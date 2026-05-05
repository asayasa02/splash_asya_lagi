import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/siswa.dart';

class ApiService {
  // GANTI IP SESUAI KEBUTUHAN:
  // Emulator Android: 10.0.2.2
  // Device fisik: IP LAN komputer (misal 192.168.1.xxx)
  // iOS Simulator: localhost
  static const String baseUrl = 'http://10.0.2.2/biodata_siswa/backend';

  // CREATE
  static Future<Map<String, dynamic>> createSiswa(Siswa siswa) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/create.php'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(siswa.toJson()),
      );
      return json.decode(response.body);
    } catch (e) {
      return {'success': false, 'message': 'Gagal terhubung ke server: $e'};
    }
  }

  // READ ALL
  static Future<Map<String, dynamic>> getAllSiswa({String? search}) async {
    try {
      String url = '$baseUrl/read.php';
      if (search != null && search.isNotEmpty) {
        url += '?search=$search';
      }
      final response = await http.get(Uri.parse(url));
      return json.decode(response.body);
    } catch (e) {
      return {'success': false, 'message': 'Gagal terhubung ke server: $e', 'data': []};
    }
  }

  // READ BY ID
  static Future<Map<String, dynamic>> getSiswaById(int id) async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/read.php?id=$id'));
      return json.decode(response.body);
    } catch (e) {
      return {'success': false, 'message': 'Gagal terhubung ke server: $e'};
    }
  }

  // UPDATE
  static Future<Map<String, dynamic>> updateSiswa(Siswa siswa) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/update.php'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(siswa.toJson()),
      );
      return json.decode(response.body);
    } catch (e) {
      return {'success': false, 'message': 'Gagal terhubung ke server: $e'};
    }
  }

  // DELETE
  static Future<Map<String, dynamic>> deleteSiswa(int id) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/delete.php'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({'id': id}),
      );
      return json.decode(response.body);
    } catch (e) {
      return {'success': false, 'message': 'Gagal terhubung ke server: $e'};
    }
  }
}