// login_bloc.dart

import 'package:bloc_practice/repository/auth_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'login_event.dart';
import 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final AuthRepository repository;
  LoginBloc(this.repository) : super(const LoginInitial()) {
    // Register each event handler in the constructor
    on<LoginButton>(_onLoginButtonPressed);
    on<LogoutButton>(_onLogoutButtonPressed);
  }

  Future<void> _onLoginButtonPressed(
      LoginButton event,
      Emitter<LoginState> emit,
      ) async {
    emit(const LoginLoading());

    try {
      final token = await repository.login(
        event.username,
        event.password,
      );


      emit(LoginSuccess(token));

    } catch (e) {
      emit(LoginFailure(e.toString()));
    }
  }

  void _onLogoutButtonPressed(
      LogoutButton event,
      Emitter<LoginState> emit,
      ) {
    emit(const LoginInitial());
  }
}