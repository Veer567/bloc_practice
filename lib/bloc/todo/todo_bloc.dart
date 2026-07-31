// ignore: depend_on_referenced_packages
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';
import 'package:uuid/uuid.dart';

import 'model/todo_model.dart';

part 'todo_event.dart';
part 'todo_state.dart';

class TodoBloc extends Bloc<TodoEvent, TodoState> {
  final _uuid = const Uuid();

  TodoBloc() : super(TodoLoaded(todos: [])) {
    on<AddTodo>(_onAddTodo);
    on<ToggleTodo>(_onToggleTodo);
    on<DeleteTodo>(_onDeleteTodo);
  }

  void _onAddTodo(AddTodo event, Emitter<TodoState> emit) {
    if (state is! TodoLoaded) return;
    final current = state as TodoLoaded;
    final newTodo = Todo(id: _uuid.v4(), title: event.title);
    emit(
      TodoLoaded(
        todos: [...current.todos, newTodo],
        lastAddedTitle: event.title, // triggers snackBar
      ),
    );
    // Clear lastAddedTitle so snackBar doesn't re-fire on unrelated rebuilds
    emit(TodoLoaded(todos: [...current.todos, newTodo]));
  }

  void _onToggleTodo(ToggleTodo event, Emitter<TodoState> emit) {
    if (state is! TodoLoaded) return;
    final current = state as TodoLoaded;
    emit(
      TodoLoaded(
        todos: current.todos.map((todo) {
          return todo.id == event.id
              ? todo.copyWith(isCompleted: !todo.isCompleted)
              : todo;
        }).toList(),
      ),
    );
  }

  void _onDeleteTodo(DeleteTodo event, Emitter<TodoState> emit) {
    if (state is! TodoLoaded) return;
    final current = state as TodoLoaded;
    emit(
      TodoLoaded(todos: current.todos.where((t) => t.id != event.id).toList()),
    );
  }
}
