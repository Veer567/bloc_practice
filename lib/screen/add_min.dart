import 'package:bloc_practice/cubit/counter_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/counter/counter_bloc.dart';
import '../bloc/counter/counter_event.dart';

class AddMin extends StatelessWidget {
  const AddMin({super.key});

  @override
  Widget build(BuildContext context) {
    final counter = BlocProvider.of<CounterCubit>(context);
    final counterBloc = BlocProvider.of<CounterBloc>(context);

    return Scaffold(
      appBar: AppBar(title: Text('AddMin')),
      floatingActionButton: Column(
        spacing: 5,
        mainAxisAlignment: .end,
        children: [
          FloatingActionButton(
            onPressed: () => counterBloc.add(CounterIncrement()),
            //counter.increment,
            child: Icon(Icons.add),
          ),
          FloatingActionButton(
            onPressed: counter.decrement,
            child: Icon(Icons.horizontal_rule_rounded),
          ),
        ],
      ),
    );
  }
}
