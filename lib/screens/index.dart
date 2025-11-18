import 'package:flutter/material.dart';
import '../models/model.dart';
import '../database/task_service.dart';
import 'screen.dart';

// Главный экран приложения — список задач
class IndexScreen extends StatefulWidget {
  const IndexScreen({super.key});

  @override
  State<IndexScreen> createState() => _IndexScreenState();
}

class _IndexScreenState extends State<IndexScreen> {
  List<Task> tasks = []; // Все задачи из базы
  bool showCompleted = false; // false = активные, true = выполненные

  @override
  void initState() {
    super.initState();
    _loadTasks(); // Загружаем задачи при запуске
  }

  // Загружаем задачи из базы
  Future<void> _loadTasks() async {
    final loaded = await TaskService.getAll();
    setState(() => tasks = loaded);
  }

  // Фильтруем задачи по текущей вкладке
  List<Task> get filteredTasks =>
      tasks.where((task) => task.isCompleted == showCompleted).toList();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Todo'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          // Переключатель вкладок: Активные / Выполненные
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                _tabButton('Активные', !showCompleted),
                const SizedBox(width: 12),
                _tabButton('Выполненные', showCompleted),
              ],
            ),
          ),

          // Список задач или сообщение "пусто"
          Expanded(
            child: filteredTasks.isEmpty
                ? Center(
                    child: Text(
                      showCompleted
                          ? 'Нет выполненных задач'
                          : 'Нет запланированных задач',
                      style: const TextStyle(
                          fontSize: 18,
                          color: Color.fromARGB(255, 253, 195, 195)),
                    ),
                  )
                : ListView.builder(
                    itemCount: filteredTasks.length,
                    itemBuilder: (context, index) {
                      final task = filteredTasks[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 4),
                        child: ListTile(
                          // Чекбокс для отметки выполнения
                          leading: Checkbox(
                            value: task.isCompleted,
                            onChanged: (_) {
                              TaskService.toggle(task.id!, !task.isCompleted)
                                  .then((_) => _loadTasks());
                            },
                          ),
                          title: Text(
                            task.title,
                            style: TextStyle(
                              decoration: task.isCompleted
                                  ? TextDecoration
                                      .lineThrough // если выполнина то --------
                                  : null, // если нет то обычный текст
                              color: task.isCompleted
                                  ? Colors.grey
                                  : Colors.black87,
                            ),
                          ),
                          subtitle: task.description.isNotEmpty
                              ? Text(task.description)
                              : null,
                          trailing: const Icon(Icons.edit), //  карандаш
                          //Что происходит, нажимаем на задачу ИЛИ на карандаш
                          onTap: () {
                            // Переходим на экран редактирования задачи
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => TaskScreen(
                                      task: task)), //  переходим в screen.dart
                            ).then((_) =>
                                _loadTasks()); //  после возврата обновляем список
                          },
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      // Кнопка добавления новой задачи
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const TaskScreen()),
          ).then((_) => _loadTasks());
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  // Кнопка переключения вкладок
  Widget _tabButton(String text, bool isActive) {
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => showCompleted = !showCompleted),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            color: isActive ? Colors.blue : Colors.grey[300],
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: isActive ? Colors.white : Colors.black87,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}
