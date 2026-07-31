part of 'todo_bloc.dart';

@immutable
sealed class TodoState extends Equatable {
  const TodoState();
}

class TodoLoaded extends TodoState {
  final List<Todo> todos;
  final String? lastAddedTitle; // Used to trigger snackBar

  const TodoLoaded({required this.todos, this.lastAddedTitle});

  @override
  List<Object?> get props => [todos, lastAddedTitle];
}
