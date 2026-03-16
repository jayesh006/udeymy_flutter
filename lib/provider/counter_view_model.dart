import 'package:flutter/material.dart';
import 'package:flutter_riverpod/legacy.dart';

// class CounterViewModel with ChangeNotifier {
//   int counter = 0;
//   int get count => counter;
//
//   void increment(){
//     counter ++;
//     notifyListeners();
//   }
// }


final stateProvider = ChangeNotifierProvider.autoDispose<CounterViewModel>((ref)=> CounterViewModel());
class CounterViewModel extends ChangeNotifier {
  int _counter = 0;
  int get counter => _counter;

  void add(){
    _counter++;
    notifyListeners();
  }

}