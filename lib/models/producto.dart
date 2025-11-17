class Producto {
  final String id;
  final String nombre;
  final double precioUnitario;
  final String unidadVenta;
  final int stockActual;

  Producto({
    required this.id,
    required this.nombre,
    required this.precioUnitario,
    required this.unidadVenta,
    required this.stockActual,
  });

  factory Producto.fromJson(Map<String, dynamic> json) {
    return Producto(
      id: json['id'] as String,
      nombre: json['nombre'] as String,
      precioUnitario: (json['precio_unitario'] as num).toDouble(),
      unidadVenta: json['unidad_venta'] as String,
      stockActual: json['stock_actual'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nombre': nombre,
      'precio_unitario': precioUnitario,
      'unidad_venta': unidadVenta,
      'stock_actual': stockActual,
    };
  }
}

class CrearProductoRequest {
  final String nombre;
  final int cantidad;
  final String unidadVenta;
  final double precioUnitario;

  CrearProductoRequest({
    required this.nombre,
    required this.cantidad,
    required this.unidadVenta,
    required this.precioUnitario,
  });

  Map<String, dynamic> toJson() {
    return {
      'nombre': nombre,
      'cantidad': cantidad,
      'unidad_venta': unidadVenta,
      'precio_unitario': precioUnitario,
    };
  }
}
