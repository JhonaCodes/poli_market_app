import 'package:flutter/material.dart';
import '../../models/persona.dart';
import '../../services/persona_service.dart';
import 'persona_form_screen.dart';

class PersonasScreen extends StatefulWidget {
  const PersonasScreen({super.key});

  @override
  State<PersonasScreen> createState() => _PersonasScreenState();
}

class _PersonasScreenState extends State<PersonasScreen> {
  final PersonaService _personaService = PersonaService();
  List<Persona> _personas = [];
  bool _isLoading = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _cargarPersonas();
  }

  Future<void> _cargarPersonas() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final personas = await _personaService.listarPersonas();
      setState(() {
        _personas = personas;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _errorMessage = e.toString();
        _isLoading = false;
      });
    }
  }

  void _navegarAFormulario() async {
    final resultado = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const PersonaFormScreen(),
      ),
    );

    if (resultado == true) {
      _cargarPersonas();
    }
  }

  Color _getPerfilColor(String perfil) {
    switch (perfil.toUpperCase()) {
      case 'CLIENTE':
        return Colors.blue;
      case 'EMPLEADO':
        return Colors.green;
      case 'ADMINISTRADOR':
        return Colors.purple;
      case 'PROVEEDOR':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Personas'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: _buildBody(),
      floatingActionButton: FloatingActionButton(
        onPressed: _navegarAFormulario,
        tooltip: 'Agregar Persona',
        child: const Icon(Icons.person_add),
      ),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_errorMessage != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 48, color: Colors.red),
            const SizedBox(height: 16),
            Text(
              'Error al cargar personas',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(_errorMessage!),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _cargarPersonas,
              child: const Text('Reintentar'),
            ),
          ],
        ),
      );
    }

    if (_personas.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.people_outline, size: 64, color: Colors.grey),
            const SizedBox(height: 16),
            Text(
              'No hay personas registradas',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            const Text('Usa el botón + para agregar una'),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: _cargarPersonas,
      child: ListView.builder(
        itemCount: _personas.length,
        itemBuilder: (context, index) {
          final persona = _personas[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            child: ExpansionTile(
              leading: CircleAvatar(
                backgroundColor: _getPerfilColor(persona.perfil),
                child: Text(
                  persona.nombre[0].toUpperCase(),
                  style: const TextStyle(color: Colors.white),
                ),
              ),
              title: Text(
                persona.nombre,
                style: const TextStyle(fontWeight: FontWeight.w500),
              ),
              subtitle: Text('Doc: ${persona.documento}'),
              trailing: Chip(
                label: Text(
                  persona.perfil,
                  style: const TextStyle(fontSize: 10),
                ),
                backgroundColor: _getPerfilColor(persona.perfil).withValues(alpha: 0.2),
              ),
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _InfoRow(label: 'ID', value: persona.id),
                      const SizedBox(height: 8),
                      _InfoRow(label: 'Nombre completo', value: persona.nombre),
                      const SizedBox(height: 8),
                      _InfoRow(label: 'Documento', value: persona.documento),
                      const SizedBox(height: 8),
                      _InfoRow(label: 'Perfil', value: persona.perfil),
                      const SizedBox(height: 8),
                      _InfoRow(label: 'Email', value: persona.email ?? 'No registrado'),
                      const SizedBox(height: 8),
                      _InfoRow(label: 'Teléfono', value: persona.telefono ?? 'No registrado'),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 120,
          child: Text(
            '$label:',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.grey,
            ),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(fontSize: 14),
          ),
        ),
      ],
    );
  }
}
