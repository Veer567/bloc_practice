import 'package:equatable/equatable.dart';

sealed class LoginEvent extends Equatable {
  const LoginEvent();

}

//LoginButton Event
class LoginButton extends LoginEvent {
  final String username;

  final String password;

  const LoginButton({required this.username, required this.password});

  @override
  List<Object?> get props => [username, password];
}

//LogoutButton event
class LogoutButton extends LoginEvent {
  const LogoutButton();
  @override
  List<Object?> get props => [];
}
