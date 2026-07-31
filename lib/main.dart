import 'package:bloc_practice/bloc/todo/todo_bloc.dart';
import 'package:bloc_practice/cubit/counter_cubit.dart';
import 'package:bloc_practice/repository/auth_repository.dart';
import 'package:bloc_practice/screen/todo_screen.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'api/auth_service.dart';
import 'bloc/counter/counter_bloc.dart';
import 'bloc/login/login_bloc.dart';

void main() {
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider<CounterBloc>(create: (_) => CounterBloc()),
        //Counter with Bloc
        BlocProvider<CounterCubit>(create: (_) => CounterCubit()),
        //Counter with Cubit
        BlocProvider(
          create: (context) => LoginBloc(AuthRepository(AuthService(Dio()))),
        ),
        //Login with bloc
        BlocProvider<TodoBloc>(create: (_) => TodoBloc()), //Todo with bloc
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: TodoScreen(),
    );
  }
}
