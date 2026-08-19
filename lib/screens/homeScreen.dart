import 'package:flutter/material.dart';
import '../widgets/drawer.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Map<String, dynamic>> tasks = [
    {'title': 'Verificar estoque', 'completed': false, 'completedBy': null},
    {'title': 'Limpar bancadas', 'completed': true, 'completedBy': 'João'},
    {'title': 'Conferir equipamentos', 'completed': false, 'completedBy': null},
    {'title': 'Verificar geladeiras', 'completed': false, 'completedBy': null},
    {'title': 'Repor bebidas', 'completed': true, 'completedBy': 'Maria'},
  ];

  @override
  Widget build(BuildContext context) {
    final completedTasks = tasks.where((task) => task['completed'] == true).length;
    final progress = tasks.isEmpty ? 0.0 : completedTasks / tasks.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Checklist'),
      ),
      drawer: const DrawerWidget(),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Checklist de Hoje',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '19 de Agosto de 2026',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Progresso',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  '$completedTasks/${tasks.length}',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            LinearProgressIndicator(
              value: progress,
              minHeight: 6,
            ),
            const SizedBox(height: 24),
            Expanded(
              child: ListView(
                children: tasks.map((task) {
                  return CheckboxListTile(
                    value: task['completed'],
                    title: Text(task['title']),
                    subtitle: task['completedBy'] != null
                        ? Text('Feito por ${task['completedBy']}')
                        : null,
                    onChanged: (value) {
                      setState(() {
                        task['completed'] = value;
                        task['completedBy'] = value == true ? 'Você' : null;
                      });
                    },
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
