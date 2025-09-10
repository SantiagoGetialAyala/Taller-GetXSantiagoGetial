import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/student_controller.dart';

class StatsScreen extends StatelessWidget {
  const StatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final students = Provider.of<StudentController>(context).students;

    final total = students.length;
    final averageAge = students.isEmpty
        ? 0
        : students.map((s) => s.age).reduce((a, b) => a + b) / total;
    final youngest = students.isEmpty
        ? null
        : students.reduce((a, b) => a.age < b.age ? a : b);
    final oldest = students.isEmpty
        ? null
        : students.reduce((a, b) => a.age > b.age ? a : b);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Estadísticas"),
        backgroundColor: Colors.indigo,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: total == 0
            ? const Center(child: Text("No hay estudiantes"))
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("👥 Total estudiantes: $total",
                      style: const TextStyle(fontSize: 18)),
                  const SizedBox(height: 10),
                  Text("📊 Promedio de edad: ${averageAge.toStringAsFixed(1)}",
                      style: const TextStyle(fontSize: 18)),
                  const SizedBox(height: 10),
                  if (youngest != null)
                    Text("🧒 Más joven: ${youngest.name} (${youngest.age} años)",
                        style: const TextStyle(fontSize: 18)),
                  const SizedBox(height: 10),
                  if (oldest != null)
                    Text("👴 Mayor: ${oldest.name} (${oldest.age} años)",
                        style: const TextStyle(fontSize: 18)),
                ],
              ),
      ),
    );
  }
}
