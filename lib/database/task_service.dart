import 'db_lab3.dart';
import '../models/model.dart';

// Сервис — слой, отвечающий за все действия с задачами (CRUD)
class TaskService {
  // Получить все задачи из базы
  static Future<List<Task>> getAll() async {
    final db = await DBLab3.db;
    final List<Map<String, dynamic>> maps = await db.query('tasks');
    return maps.map((map) => Task.fromMap(map)).toList();
  }

  // Добавить новую задачу
  static Future<void> add(Task task) async {
    final db = await DBLab3.db;
    await db.insert('tasks', task.toMap());
  }

  // Обновить существующую задачу (например, изменить текст)
  static Future<void> update(Task task) async {
    final db = await DBLab3.db;
    await db.update(
      'tasks',
      task.toMap(),
      where: 'id = ?', // Ищем по ID
      whereArgs: [task.id], // Подставляем значение ID
    );
  }

  // Удалить задачу по ID
  static Future<void> delete(int id) async {
    final db = await DBLab3.db;
    await db.delete('tasks', where: 'id = ?', whereArgs: [id]);
  }

  // Переключить статус выполнения
  static Future<void> toggle(int id, bool completed) async {
    final db = await DBLab3.db;
    await db.update(
      'tasks',
      {'isCompleted': completed ? 1 : 0},
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
