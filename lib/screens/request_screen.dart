import 'package:flutter/material.dart';
import '../services/n8n_service.dart';

class RequestScreen extends StatefulWidget {
  const RequestScreen({super.key});

  @override
  State<RequestScreen> createState() => _RequestScreenState();
}

class _RequestScreenState extends State<RequestScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nombreController = TextEditingController();
  final _programaController = TextEditingController();
  final _tipoSolicitudController = TextEditingController();
  final _descripcionController = TextEditingController();
  final _service = N8nService();

  bool _loading = false;

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _loading = true;
    });

    final result = await _service.sendRequest(
      nombre: _nombreController.text,
      programa: _programaController.text,
      tipoSolicitud: _tipoSolicitudController.text,
      descripcion: _descripcionController.text,
    );

    setState(() {
      _loading = false;
    });

    if (!mounted) return;

    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(result.success ? 'Éxito' : 'Error'),
        content: Text(
          result.siguientePaso != null && result.siguientePaso!.isNotEmpty
              ? '${result.message}\n\n${result.siguientePaso}'
              : result.message,
        ),
        ),

    );
  }

  @override
  void dispose() {
    _nombreController.dispose();
    _programaController.dispose();
    _tipoSolicitudController.dispose();
    _descripcionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Solicitud estudiantil'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _nombreController,
                decoration: const InputDecoration(labelText: 'Nombre'),
                validator: (value) =>
                value == null || value.isEmpty ? 'Ingrese su nombre' : null,
              ),
              TextFormField(
                controller: _programaController,
                decoration: const InputDecoration(labelText: 'Programa'),
                validator: (value) =>
                value == null || value.isEmpty ? 'Ingrese su programa' : null,
              ),
              TextFormField(
                controller: _tipoSolicitudController,
                decoration: const InputDecoration(labelText: 'Tipo de solicitud'),
                validator: (value) => value == null || value.isEmpty
                    ? 'Ingrese el tipo de solicitud'
                    : null,
              ),
              TextFormField(
                controller: _descripcionController,
                decoration: const InputDecoration(labelText: 'Descripción'),
                maxLines: 4,
                validator: (value) => value == null || value.isEmpty
                    ? 'Ingrese una descripción'
                    : null,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _loading ? null : _submit,
                child: _loading
                    ? const CircularProgressIndicator()
                    : const Text('Enviar solicitud'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}