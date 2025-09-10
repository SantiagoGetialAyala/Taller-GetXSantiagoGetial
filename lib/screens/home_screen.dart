import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/student_controller.dart';
import 'add_student_screen.dart';
import 'stats_screen.dart';
import 'student_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String query = "";
  String sortBy = "none"; // none, name, age, grade

  @override
  Widget build(BuildContext context) {
    final studentController = Provider.of<StudentController>(context);

    // 🔎 Filtrar
    var filteredStudents = studentController.students
        .where((s) => s.name.toLowerCase().contains(query.toLowerCase()))
        .toList();

    // 🔀 Ordenar
    if (sortBy == "name") {
      filteredStudents.sort((a, b) => a.name.compareTo(b.name));
    } else if (sortBy == "age") {
      filteredStudents.sort((a, b) => a.age.compareTo(b.age));
    } else if (sortBy == "grade") {
      filteredStudents.sort((a, b) => a.grade.compareTo(b.grade));
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Lista de Estudiantes'),
        backgroundColor: Colors.indigo,
        actions: [
          // 📊 Botón estadísticas
          IconButton(
            icon: const Icon(Icons.bar_chart),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const StatsScreen()),
              );
            },
          ),
          // 🔽 Botón ordenar
          PopupMenuButton<String>(
            onSelected: (value) {
              setState(() {
                sortBy = value;
              });
            },
            itemBuilder: (context) => const [
              PopupMenuItem(value: "none", child: Text("Sin orden")),
              PopupMenuItem(value: "name", child: Text("Ordenar por nombre")),
              PopupMenuItem(value: "age", child: Text("Ordenar por edad")),
              PopupMenuItem(value: "grade", child: Text("Ordenar por grado")),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          // 🔍 Barra de búsqueda
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              decoration: const InputDecoration(
                labelText: "Buscar estudiante...",
                prefixIcon: Icon(Icons.search),
              ),
              onChanged: (value) {
                setState(() {
                  query = value;
                });
              },
            ),
          ),
          // 📋 Lista de estudiantes
          Expanded(
            child: filteredStudents.isEmpty
                ? const Center(child: Text("No hay estudiantes"))
                : ListView.builder(
                    itemCount: filteredStudents.length,
                    itemBuilder: (context, index) {
                      final student = filteredStudents[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 6),
                        child: ListTile(
                          leading: CircleAvatar(
                            child: Text(student.name[0]),
                          ),
                          title: Text(student.name),
                          subtitle: Text(
                              "Edad: ${student.age} | Grado: ${student.grade}"),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    StudentDetailScreen(student: student),
                              ),
                            );
                          },
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.edit, color: Colors.blue),
                                onPressed: () {
                                  _showEditDialog(
                                    context,
                                    studentController,
                                    student.id,
                                    student.name,
                                    student.age,
                                    student.grade,
                                  );
                                },
                              ),
                              IconButton(
                                icon: const Icon(Icons.delete, color: Colors.red),
                                onPressed: () {
                                  studentController.removeStudent(student.id);
                                },
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.indigo,
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddStudentScreen()),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  //  Editar estudiante (nombre, edad, grado)
  void _showEditDialog(BuildContext context, StudentController controller,
      String id, String oldName, int oldAge, String oldGrade) {
    final nameController = TextEditingController(text: oldName);
    final ageController = TextEditingController(text: oldAge.toString());
    final gradeController = TextEditingController(text: oldGrade);

    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: const Text("Editar Estudiante"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(labelText: "Nombre"),
              ),
              TextField(
                controller: ageController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: "Edad"),
              ),
              TextField(
                controller: gradeController,
                decoration: const InputDecoration(labelText: "Grado"),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancelar"),
            ),
            ElevatedButton(
              onPressed: () {
                final newName = nameController.text;
                final newAge = int.tryParse(ageController.text) ?? oldAge;
                final newGrade = gradeController.text;

                controller.updateStudent(id, newName, newAge, newGrade);
                Navigator.pop(context);
              },
              child: const Text("Guardar"),
            ),
          ],
        );
      },
    );
  }
}
