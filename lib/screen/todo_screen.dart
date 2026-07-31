import 'package:bloc_practice/bloc/todo/todo_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TodoScreen extends StatelessWidget {
  const TodoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final todos = BlocProvider.of<TodoBloc>(context);
    
    return Scaffold(
      appBar: AppBar(title: const Text('BLoC Todos')),
      body: BlocConsumer<TodoBloc, TodoState>(
        // listener fires side effects (snackBar) — not rebuilds
        listener: (context, state) {
          if (state is TodoLoaded && state.lastAddedTitle != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Added: ${state.lastAddedTitle}')),
            );
          }
        },
        // builder handles UI
        builder: (context, state) {
          if (state is TodoLoaded) {
            return Column(
              children: [
                _AddTodoField(),
                Expanded(
                  child: ListView.builder(
                    itemCount: state.todos.length,
                    itemBuilder: (context, index) {
                      final todo = state.todos[index];
                      return ListTile(
                        title: Text(
                          todo.title,
                          style: TextStyle(
                            decoration: todo.isCompleted
                                ? TextDecoration.lineThrough
                                : null,
                          ),
                        ),
                        leading: Checkbox(
                          value: todo.isCompleted,
                          onChanged: (_) =>
                             todos.add(ToggleTodo(todo.id)),
                        ),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete),
                          onPressed: () =>
                              todos.add(DeleteTodo(todo.id)),
                        ),
                      );
                    },
                  ),
                ),
              ],
            );
          }
          return const SizedBox();
        },
      ),
    );
  }
}

class _AddTodoField extends StatefulWidget {
  @override
  State<_AddTodoField> createState() => _AddTodoFieldState();
}

class _AddTodoFieldState extends State<_AddTodoField> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    context.read<TodoBloc>().add(AddTodo(text));
    _controller.clear();
  }

  @override
  Widget build(BuildContext context) {

    return Padding(
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _controller,
              decoration: const InputDecoration(hintText: 'New todo...'),
              onSubmitted: (_) => _submit(),
            ),
          ),
          IconButton(icon: const Icon(Icons.add), onPressed: _submit),
        ],
      ),
    );
  }
}
