import 'package:bloc_practice/bloc/counter/counter_bloc.dart';
import 'package:bloc_practice/bloc/counter/counter_event.dart';
import 'package:bloc_practice/cubit/counter_cubit.dart';
import 'package:bloc_practice/screen/add_min.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final counter = BlocProvider.of<CounterCubit>(context);
    final counterBloc = BlocProvider.of<CounterBloc>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('Counter App'),
        actions: [
          IconButton(
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => AddMin()),
            ),
            icon: Card(child: Icon(Icons.navigate_next, size: 25)),
          ),
        ],
      ),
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
      body: Center(
        child: BlocBuilder<CounterBloc, int>(
          builder: (context, count) => Text('Count: $count'),
        ),
      ),
    );
  }
}
