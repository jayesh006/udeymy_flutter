import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:provider/provider.dart';
// import 'package:udeymy/provider/Counter_view_model.dart';
import 'package:udeymy/provider/counter_view_model.dart';


// Provider
// class CounterView extends StatefulWidget {
//   const CounterView({super.key});
//
//   @override
//   State<CounterView> createState() => _CounterViewState();
// }
//
// class _CounterViewState extends State<CounterView> {
//   @override
//   Widget build(BuildContext context) {
//     return ChangeNotifierProvider<CounterViewModel>(
//       create: (_) => CounterViewModel(),
//       child: Consumer<CounterViewModel>(
//         builder:
//             (context, model, child) => SafeArea(
//               child: Scaffold(
//                 appBar: AppBar(title: Text("State Management")),
//                 body: Center(
//                   child: Text(model.counter.toString(), style: TextStyle(fontSize: 50.0)),
//                 ),
//                 floatingActionButton: FloatingActionButton(
//                   onPressed: () {
//                     model.increment();
//                   },
//                   child: Icon(Icons.add),
//                 ),
//               ),
//             ),
//       ),
//     );
//   }
// }


// riverpod
class CounterView extends ConsumerWidget {
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.watch(stateProvider);
    return Scaffold(
      appBar: AppBar(title: Text("State Management")),
      body: Center(child: Text(provider.counter.toString(), style: TextStyle(fontSize: 50.0))),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          provider.add();
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
