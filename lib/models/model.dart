class Task {
  int? id; // Уникальный ID из базы данных (может быть null при создании новой)
  String title; // Обязательное название задачи
  String description; // Необязательное описание
  bool isCompleted; // true = задача выполнена, false = ещё нет

  // Конструктор — создаём новую задачу
  Task({
    this.id,
    required this.title,
    this.description = '',
    this.isCompleted = false,
  });

  // Преобразуем объект Task в формат Map — чтобы сохранить в SQLite
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'isCompleted':
          isCompleted ? 1 : 0, // SQLite хранит булевы значения как 0 и 1
    };
  }

  // Создаём объект Task из данных, полученных из базы
  factory Task.fromMap(Map<String, dynamic> map) {
    return Task(
      id: map['id'] as int?,
      title: map['title'] as String,
      description:
          map['description'] as String? ?? '', // если null — пустая строка
      isCompleted: (map['isCompleted'] as int) == 1,
    );
  }
}
