import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("GetX")),
      body: Column(
        children: [
          // Dialog Box
          Card(
            child: ListTile(
              title: Text("GetX Dialog Alert"),
              subtitle: Text("Get dialog alert with GetX"),
              onTap: () {
                Get.defaultDialog(
                  title: "Delete chat",
                  titlePadding: EdgeInsets.only(top: 20),
                  contentPadding: EdgeInsets.all(20),
                  middleText: "Are you sure you want to delete this chat?",
                  content: Column(
                    children: [
                      Text("Content")
                    ],
                  ),
                  confirm: TextButton(onPressed: (){
                    Get.back();
                  }, child: Text("Ok"))
                );
              },
            ),
          ),
        //   Bottom sheet
          Card(
            child: ListTile(
              title: Text("GetX Bottom Sheet"),
              subtitle: Text("Bottom sheet with GetX"),
              onTap: () {
                Get.bottomSheet(Container(
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(30)
                  ),
                  height: 300,
                  child: ListView.builder(itemBuilder: (cont, index){
                    return ListTile(
                      leading: Icon(Icons.light_mode),
                      title: Text("Light Theme"),
                      onTap: (){
                        Get.changeTheme(ThemeData.light());
                      },
                    );
                  }, itemCount: 20,),
                ));
              },
            ),
          ),
          
          Center(
            child: TextButton(onPressed: (){
              Get.toNamed("/screenOne", arguments: [
                "Screen One"
              ]);
            }, child: Text("Go to Screen One")),
          )
        ],
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () {
          Get.snackbar(
            "Snack Bar",
            "GetX Example",
            mainButton: TextButton(onPressed: () {}, child: Text("Click")),
          );
        },
      ),
    );
  }
}
