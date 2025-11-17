import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/producto.dart';
import 'api_service.dart';

class ProductoService {
  Future<List<Producto>> listarProductos() async {
    try {
      final response = await http
          .get(
            Uri.parse('${ApiConfig.baseUrl}/productos'),
            headers: ApiConfig.headers,
          )
          .timeout(ApiConfig.timeout);

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.map((json) => Producto.fromJson(json)).toList();
      } else {
        throw Exception('Error al listar productos: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error de conexión: $e');
    }
  }

  Future<Map<String, dynamic>> crearProducto(
      CrearProductoRequest request) async {
    try {
      final response = await http
          .post(
            Uri.parse('${ApiConfig.baseUrl}/productos'),
            headers: ApiConfig.headers,
            body: json.encode(request.toJson()),
          )
          .timeout(ApiConfig.timeout);

      if (response.statusCode == 201) {
        return json.decode(response.body);
      } else {
        String errorMessage = 'Error al crear producto';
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
