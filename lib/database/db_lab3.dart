import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/model.dart';

// Класс отвечает за создание и открытие базы данных SQLite
// Используем паттерн Singleton — база открывается только один раз
class DBLab3 {
  static Database? _db; // Храним единственный экземпляр базы

  // Получаем базу. Если ещё не открыта — открываем
  static Future<Database> get db async {
    _db ??= await _init(); // Если _db == null — инициализируем
    return _db!;
  }

  // Создаём файл базы данных и таблицу при первом запуске
  static Future<Database> _init() async {
    // Получаем путь к папке, где разрешено хранить данные приложения
    final databasesPath = await getDatabasesPath();
    final path = join(databasesPath, 'lab3_todo.db'); // Полный путь  к базе

    // Открываем (или создаём) базу данных
    return await openDatabase(
      path,
      version: 1, // Версия базы — если поменяем структуру, можно будет обновить
      onCreate: (db, version) async {
        // Создаём таблицу tasks
        await db.execute('''
          CREATE TABLE tasks (
            id INTEGER PRIMARY KEY AUTOINCREMENT,  -- Автоматический ID
            title TEXT NOT NULL,                   -- Название обязательно
            description TEXT,                      -- Описание (может быть пустым)
            isCompleted INTEGER DEFAULT 0         -- 0 = не выполнена, 1 = выполнена
          )
        ''');

        // Добавляем первую задачу, чтобы при первом запуске список не был пустым
        await db.insert(
            'tasks',
            Task(
              title: 'Сделать лабораторную работу №3',
              description: 'По Flutter и SQLite — уже почти готово!',
            ).toMap());
      },
    );
  }
}
