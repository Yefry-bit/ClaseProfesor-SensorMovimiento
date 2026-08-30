import 'package:ejercicio/models/clase.dart';
import 'package:flutter/material.dart';

class ClaseForm extends StatefulWidget {
  const ClaseForm({super.key});

  @override
  State<ClaseForm> createState() => _ClaseFormState();
}

class _ClaseFormState extends State<ClaseForm> {
  final _formKey = GlobalKey<FormState>();
  final _tituloCtrl = TextEditingController();
  final _duracionCtrl = TextEditingController();
  String _tipo = 'clase_teorica';

  void _guardar() {
    if (!_formKey.currentState!.validate()) return;

    final nuevoId = misClases.isEmpty
        ? 1
        : misClases.map((c) => c.id).reduce((a, b) => a > b ? a : b) + 1;

    final nueva = Clase(
      id: nuevoId,
      tipo: _tipo,
      titulo: _tituloCtrl.text.trim(),
      duracionMin: int.parse(_duracionCtrl.text),
      profesor: null, // se crea sin profesor
    );

    Navigator.pop(context, nueva);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Nueva Clase')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _tituloCtrl,
                decoration: const InputDecoration(labelText: 'Título'),
                validator: (v) => (v == null || v.isEmpty) ? 'Requerido' : null,
              ),
              DropdownButtonFormField<String>(
                initialValue: _tipo,
                items: const [
                  DropdownMenuItem(
                    value: 'clase_teorica',
                    child: Text('Clase teórica'),
                  ),
                  DropdownMenuItem(
                    value: 'clase_practica',
                    child: Text('Clase práctica'),
                  ),
                  DropdownMenuItem(
                    value: 'clase_taller',
                    child: Text('Taller'),
                  ),
                ],
                onChanged: (v) => setState(() => _tipo = v!),
                decoration: const InputDecoration(labelText: 'Tipo'),
              ),
              TextFormField(
                controller: _duracionCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Duración (min)'),
                validator: (v) => (v == null || int.tryParse(v) == null)
                    ? 'Número inválido'
                    : null,
              ),
              const SizedBox(height: 12),
              const Text(
                'El profesor se puede asignar más adelante.',
                style: TextStyle(fontStyle: FontStyle.italic, fontSize: 12),
              ),
              const SizedBox(height: 20),
              ElevatedButton(onPressed: _guardar, child: const Text('Guardar')),
            ],
          ),
        ),
      ),
    );
  }
}
