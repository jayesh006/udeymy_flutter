import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
class Screenone extends StatefulWidget {
  var args;
   Screenone({super.key, this.args});

  @override
  State<Screenone> createState() => _ScreenoneState();
}

class _ScreenoneState extends State<Screenone> {

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    log(Get.arguments[0]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("${Get.arguments[0]}"),
      ),
    );
  }
}
