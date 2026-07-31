
import 'package:equatable/equatable.dart';

abstract class LoginState extends Equatable{
  const LoginState();
}
class LoginInitial extends LoginState{
  const LoginInitial();
  @override
  List<Object?> get props => [];
}
class LoginLoading extends LoginState{
  const LoginLoading();
  @override

  List<Object?> get props => [];
}

class LoginSuccess extends LoginState{
  final String token;

  const LoginSuccess(this.token);

  @override
  List<Object?> get props => [token];
}

class LoginFailure extends LoginState{
  final String error;
  const LoginFailure(this.error);

  @override
  List<Object?> get props => [error];
}