import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/persona.dart';
import 'api_service.dart';

class PersonaService {
  Future<List<Persona>> listarPersonas() async {
    try {
      final response = await http
          .get(
            Uri.parse('${ApiConfig.baseUrl}/personas'),
            headers: ApiConfig.headers,
          )
          .timeout(ApiConfig.timeout);

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.map((json) => Persona.fromJson(json)).toList();
      } else {
        throw Exception('Error al listar personas: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error de conexión: $e');
    }
  }

  Future<Map<String, dynamic>> crearPersona(CrearPersonaRequest request) async {
    try {
      final response = await http
          .post(
            Uri.parse('${ApiConfig.baseUrl}/personas'),
            headers: ApiConfig.headers,
            body: json.encode(request.toJson()),
          )
          .timeout(ApiConfig.timeout);

      if (response.statusCode == 201) {
        return json.decode(response.body);
      } else {
        String errorMessage = 'Error al crear persona';
        try {
          final errorData = json.decode(response.body);
          errorMessage = errorData['error'] ?? errorMessage;
        } catch (_) {
          errorMessage = 'Error HTTP ${response.statusCode}: ${response.body}';
        }
        throw Exception(errorMessage);
      }
    } catch (e) {
      if (e is Exception) rethrow;
      throw Exception('Error de conexión: $e');
    }
  }
}
