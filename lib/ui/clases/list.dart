import 'package:ejercicio/models/clase.dart';
import 'package:ejercicio/ui/clases/clase_form.dart';
import 'package:flutter/material.dart';

class ClaseList extends StatefulWidget {
  const ClaseList({super.key});

  @override
  State<ClaseList> createState() => _ClaseListState();
}

class _ClaseListState extends State<ClaseList> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Listado de Clases'),
        actions: [
          IconButton(
            onPressed: () async {
              final nuevaClase = await Navigator.push<Clase>(
                context,
                MaterialPageRoute(builder: (_) => const ClaseForm()),
              );
              if (nuevaClase != null) {
                setState(() {
                  misClases.add(nuevaClase);
                });
              }
            },
            icon: const Icon(Icons.add),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: misClases.length,
        itemBuilder: (BuildContext context, int index) {
          final clase = misClases[index];
          final tieneProfesor = clase.profesor != null;

          return ListTile(
            leading: CircleAvatar(child: Text('${clase.id}')),
            title: Text(clase.titulo),
            subtitle: Text(
              tieneProfesor ? clase.profesor!.nombre : 'Sin profesor asignado',
              style: tieneProfesor
                  ? null
                  : const TextStyle(
                      fontStyle: FontStyle.italic,
                      color: Colors.grey,
                    ),
            ),
            trailing: CircleAvatar(
              radius: 20,
              child: Text('${clase.duracionMin}'),
            ),
            onLongPress: () {
              print('Presionado Largo');
              misClases.removeAt(index);
              setState(() {});
            },
            onTap: () {
              print(index);
            },
          );
        },
      ),
    );
  }
}
