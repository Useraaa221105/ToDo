import 'package:flutter/material.dart';
import '../models/model.dart';
import '../database/task_service.dart';

// Экран формы: используется и для создания новой задачи, и для редактирования
class TaskScreen extends StatefulWidget {
  final Task? task; // null = новая задача, не null = редактирование
  const TaskScreen({super.key, this.task});

  @override
  State<TaskScreen> createState() => _TaskScreenState();
}

class _TaskScreenState extends State<TaskScreen> {
  final _titleController = TextEditingController();
  final _descController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Если редактируем — заполняем поля текущими данными
    if (widget.task != null) {
      _titleController.text = widget.task!.title;
      _descController.text = widget.task!.description;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:
            Text(widget.task == null ? 'Новая задача' : 'Редактировать задачу'),
        actions: [
          // Показываем кнопку удаления только при редактировании
          if (widget.task != null)
            IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              onPressed: () async {
                await TaskService.delete(widget.task!.id!);
                if (context.mounted)
                  Navigator.pop(context, true); // true = обновить список
              },
            ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: 'Название задачи',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _descController,
              decoration: const InputDecoration(
                labelText: 'Описание (необязательно)',
                border: OutlineInputBorder(),
              ),
              maxLines: 4,
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () async {
                  // Проверяем, что название не пустое
                  if (_titleController.text.trim().isEmpty) return;

                  final task = Task(
                    id: widget.task?.id,
                    title: _titleController.text.trim(),
                    description: _descController.text.trim(),
                    isCompleted: widget.task?.isCompleted ?? false,
                  );

                  // Добавляем или обновляем
                  if (widget.task == null) {
                    await TaskService.add(task);
                  } else {
                    await TaskService.update(task);
                  }

                  if (context.mounted) Navigator.pop(context, true);
                },
                child: Text(widget.task == null ? 'Добавить' : 'Сохранить'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
