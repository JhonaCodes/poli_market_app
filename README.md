# PoliMarket App

Aplicación móvil simple en Flutter para gestionar productos y usuarios del sistema PoliMarket.

## Características

- **Gestión de Productos**: Lista y creación de productos con stock y precios
- **Gestión de Personas**: Lista y creación de personas (clientes, empleados, etc.)
- **Navegación simple**: Bottom navigation bar para alternar entre secciones
- **Sin librerías de estado**: Usa StatefulWidget y setState nativo de Flutter

## Estructura del Proyecto

```
lib/
├── main.dart                      # Punto de entrada
├── models/                        # Modelos de datos
│   ├── producto.dart
│   └── persona.dart
├── services/                      # Servicios HTTP
│   ├── api_service.dart          # Configuración de API
│   ├── producto_service.dart
│   └── persona_service.dart
└── screens/                       # Pantallas de la app
    ├── home_screen.dart          # Pantalla principal con navegación
    ├── productos/
    │   ├── productos_screen.dart      # Lista de productos
    │   └── producto_form_screen.dart  # Formulario de productos
    └── personas/
        ├── personas_screen.dart       # Lista de personas
        └── persona_form_screen.dart   # Formulario de personas
```

## Requisitos Previos

- Flutter SDK 3.10 o superior
- Dart SDK
- Conexión a internet (la app consume la API en `https://api-poligran.estandar.co`)

## Configuración de la API

La aplicación está configurada para conectarse a:
```
https://api-poligran.estandar.co/v1
```

Si necesitas cambiar la URL de la API:

1. Abre `lib/services/api_service.dart`
2. Modifica el valor de `baseUrl`:

```dart
static const String baseUrl = 'https://api-poligran.estandar.co/v1';
```

## Instalación y Ejecución

1. Instalar dependencias:
```bash
flutter pub get
```

2. Verificar dispositivos disponibles:
```bash
flutter devices
```

3. Ejecutar la aplicación:
```bash
flutter run
```

## Uso de la Aplicación

### Pantalla de Productos

- Ver lista de productos existentes con stock y precios
- Presionar el botón FAB (+) para agregar un nuevo producto
- Llenar el formulario:
  - Nombre del producto
  - Cantidad inicial
  - Unidad de venta (ej: unidad, kg, litro)
  - Precio unitario
- Presionar "Guardar Producto" para crear

### Pantalla de Personas

- Ver lista de personas registradas con sus perfiles
- Presionar el botón FAB (+) para agregar una nueva persona
- Llenar el formulario:
  - Nombre completo
  - Documento
  - Perfil (CLIENTE, EMPLEADO, ADMINISTRADOR, PROVEEDOR)
  - Email (opcional)
  - Teléfono (opcional)
- Presionar "Guardar Persona" para crear

## Gestión de Estado

Esta aplicación usa la gestión de estado nativa de Flutter con `StatefulWidget` y `setState()`. No se requieren librerías adicionales de gestión de estado como Provider, Riverpod o Bloc para esta implementación simple.

## Endpoints Utilizados

### Productos
- `GET /v1/productos` - Listar todos los productos
- `POST /v1/productos` - Crear un nuevo producto

### Personas
- `GET /v1/personas` - Listar todas las personas
- `POST /v1/personas` - Crear una nueva persona

## Características de UI

- Material Design 3
- Pull to refresh en las listas
- Indicadores de carga
- Manejo de errores con mensajes informativos
- Validación de formularios
- SnackBars para feedback de acciones

## Próximas Mejoras (Opcional)

- Editar productos y personas existentes
- Eliminar productos y personas
- Búsqueda y filtros
- Ver detalles completos al hacer clic en un item
- Paginación para listas grandes
- Modo offline con caché local
