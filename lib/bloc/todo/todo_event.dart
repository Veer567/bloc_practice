part of 'todo_bloc.dart';

@immutable
sealed class TodoEvent extends Equatable{
  const TodoEvent();
}

class AddTodo extends TodoEvent{
  final String title;
  const AddTodo(this.title);
  @override
  List<Object?> get props => [title];
}

class ToggleTodo extends TodoEvent{
  final String id;
  const ToggleTodo(this.id);
  @override
  List<Object?> get props => [id];
}

class DeleteTodo extends TodoEvent{
  final String id;
  const DeleteTodo(this.id);
  @override
  List<Object?> get props => [id];

}
