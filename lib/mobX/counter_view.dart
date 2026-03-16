import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';

import 'counter.dart';

class CounterView extends StatefulWidget {
  const CounterView({super.key});

  @override
  State<CounterView> createState() => _CounterViewState();
}

class _CounterViewState extends State<CounterView> {
  final Counter counter = Counter();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(title: Text("Mobx", style: TextStyle(fontSize: 30.0)),actions: [
          IconButton(onPressed: (){
            counter.reset();
          }, icon: Icon(Icons.refresh))
        ],),
        body: Center(
          child: Observer(
            builder:
                (context) => Text(
                  counter.value.toString(),
                  style: TextStyle(fontSize: 300.0),
                ),
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () => counter.increment(),
          child: Icon(Icons.add),
          tooltip: "Increment",
        ),
      ),
    );
  }
}
