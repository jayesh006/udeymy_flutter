
import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:udeymy/mobX/counter_view.dart';
// import 'package:udeymy/routes.dart';


import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter_web_plugins/flutter_web_plugins.dart';

void main() async{

  setUrlStrategy(PathUrlStrategy());

  WidgetsFlutterBinding.ensureInitialized();
  if(kIsWeb){
    await Firebase.initializeApp(
      options: FirebaseOptions(
          apiKey: "AIzaSyBh1OH165ShgilhHUYIXzZ4wUzYg4WhTp4",
          authDomain: "jayesh-raghav.firebaseapp.com",
          projectId: "jayesh-raghav",
          storageBucket: "jayesh-raghav.firebasestorage.app",
          messagingSenderId: "998439450458",
          appId: "1:998439450458:web:d472a87f03bedf80d12563",
          measurementId: "G-J4HEV21JZG"
      )
    );
  }
  else {
    GoogleFonts.config.allowRuntimeFetching = false;
  await Firebase.initializeApp();
  }

  
  // runApp(ProviderScope(child: const MyApp()));
  runApp(const MyApp());
}



class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData.dark(),
      home: CounterView(),
    );
  }
}



// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       // Below code is for setting Routes with responsive screen
//       // onGenerateRoute: (settings) => Routes.generateRoute(settings),
//       // initialRoute: "/",
//
//       // This is how we call page instead of child tag
//       home: CounterView(),
//
//     );
//   }
// }






// AudioPlayer
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: "LaunchPad",
//       home: SafeArea(
//         child: Scaffold(
//           appBar: AppBar(
//             title: Text("LaunchPad", style: GoogleFonts.orbitron()),
//             // backgroundColor: Colors.black,
//           ),
//           body: Center(
//             child: Wrap(
//               spacing: 6,
//               runSpacing: 6,
//               children: [
//                 Pad(
//                   colorCenter: Color(0XffADCBFC),
//                   colorOutline: Color(0Xff067CCB),
//                   note: "1.mp3",
//                 ),
//                 Pad(
//                   colorCenter: Color(0Xffff2525),
//                   colorOutline: Color(0Xffc40050),
//                   note: "1.mp3",
//                 ),
//                 Pad(
//                   colorCenter: Color(0XffADCBFC),
//                   colorOutline: Color(0Xff067CCB),
//                   note: "1.mp3",
//                 ),
//                 Pad(
//                   colorCenter: Color(0XffE247FC),
//                   colorOutline: Color(0XffA23AB7),
//                   note: "1.mp3",
//                 ),
//                 Pad(
//                   colorCenter: Color(0XffADCBFC),
//                   colorOutline: Color(0Xff067CCB),
//                   note: "1.mp3",
//                 ),
//                 Pad(
//                   colorCenter: Color(0Xffff2525),
//                   colorOutline: Color(0Xffc40050),
//                   note: "1.mp3",
//                 ),
//                 Pad(
//                   colorCenter: Color(0XffADCBFC),
//                   colorOutline: Color(0Xff067CCB),
//                   note: "1.mp3",
//                 ),
//                 Pad(
//                   colorCenter: Color(0XffE247FC),
//                   colorOutline: Color(0XffA23AB7),
//                   note: "1.mp3",
//                 ),
//                 Pad(
//                   colorCenter: Color(0XffADCBFC),
//                   colorOutline: Color(0Xff067CCB),
//                   note: "1.mp3",
//                 ),
//                 Pad(
//                   colorCenter: Color(0Xffff2525),
//                   colorOutline: Color(0Xffc40050),
//                   note: "1.mp3",
//                 ),
//                 Pad(
//                   colorCenter: Color(0XffADCBFC),
//                   colorOutline: Color(0Xff067CCB),
//                   note: "1.mp3",
//                 ),
//                 Pad(
//                   colorCenter: Color(0XffE247FC),
//                   colorOutline: Color(0XffA23AB7),
//                   note: "1.mp3",
//                 ),
//                 Pad(
//                   colorCenter: Color(0XffADCBFC),
//                   colorOutline: Color(0Xff067CCB),
//                   note: "1.mp3",
//                 ),
//                 Pad(
//                   colorCenter: Color(0Xffff2525),
//                   colorOutline: Color(0Xffc40050),
//                   note: "1.mp3",
//                 ),
//                 Pad(
//                   colorCenter: Color(0XffADCBFC),
//                   colorOutline: Color(0Xff067CCB),
//                   note: "1.mp3",
//                 ),
//                 Pad(
//                   colorCenter: Color(0XffE247FC),
//                   colorOutline: Color(0XffA23AB7),
//                   note: "1.mp3",
//                 ),
//                 Pad(
//                   colorCenter: Color(0XffADCBFC),
//                   colorOutline: Color(0Xff067CCB),
//                   note: "1.mp3",
//                 ),
//                 Pad(
//                   colorCenter: Color(0Xffff2525),
//                   colorOutline: Color(0Xffc40050),
//                   note: "1.mp3",
//                 ),
//                 Pad(
//                   colorCenter: Color(0XffADCBFC),
//                   colorOutline: Color(0Xff067CCB),
//                   note: "1.mp3",
//                 ),
//                 Pad(
//                   colorCenter: Color(0XffE247FC),
//                   colorOutline: Color(0XffA23AB7),
//                   note: "1.mp3",
//                 ),
//                 Pad(
//                   colorCenter: Color(0XffADCBFC),
//                   colorOutline: Color(0Xff067CCB),
//                   note: "1.mp3",
//                 ),
//                 Pad(
//                   colorCenter: Color(0Xffff2525),
//                   colorOutline: Color(0Xffc40050),
//                   note: "1.mp3",
//                 ),
//                 Pad(
//                   colorCenter: Color(0XffADCBFC),
//                   colorOutline: Color(0Xff067CCB),
//                   note: "1.mp3",
//                 ),
//                 Pad(
//                   colorCenter: Color(0XffE247FC),
//                   colorOutline: Color(0XffA23AB7),
//                   note: "1.mp3",
//                 ),
//                 Pad(
//                   colorCenter: Color(0XffADCBFC),
//                   colorOutline: Color(0Xff067CCB),
//                   note: "1.mp3",
//                 ),
//                 Pad(
//                   colorCenter: Color(0Xffff2525),
//                   colorOutline: Color(0Xffc40050),
//                   note: "1.mp3",
//                 ),
//                 Pad(
//                   colorCenter: Color(0XffADCBFC),
//                   colorOutline: Color(0Xff067CCB),
//                   note: "1.mp3",
//                 ),
//                 Pad(
//                   colorCenter: Color(0XffE247FC),
//                   colorOutline: Color(0XffA23AB7),
//                   note: "1.mp3",
//                 ),
//                 Pad(
//                   colorCenter: Color(0XffADCBFC),
//                   colorOutline: Color(0Xff067CCB),
//                   note: "1.mp3",
//                 ),
//                 Pad(
//                   colorCenter: Color(0Xffff2525),
//                   colorOutline: Color(0Xffc40050),
//                   note: "1.mp3",
//                 ),
//                 Pad(
//                   colorCenter: Color(0XffADCBFC),
//                   colorOutline: Color(0Xff067CCB),
//                   note: "1.mp3",
//                 ),
//                 Pad(
//                   colorCenter: Color(0XffE247FC),
//                   colorOutline: Color(0XffA23AB7),
//                   note: "1.mp3",
//                 ),
//               ],
//             ),
//           ),
//           backgroundColor: Colors.black,
//         ),
//       ),
//     );
//   }
// }
//
// class Pad extends StatefulWidget {
//   final colorCenter;
//   final colorOutline;
//   final note;
//   const Pad({super.key, this.colorCenter, this.colorOutline, this.note});
//
//   @override
//   State<Pad> createState() => _PadState();
// }
//
// class _PadState extends State<Pad> {
//   late Color _colorCenter;
//   late Color _coloroutline;
//   final player = AudioPlayer();
//
//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//     _colorCenter = widget.colorCenter;
//     _coloroutline = widget.colorOutline;
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: () async {
//         setState(() {
//           _colorCenter = Colors.white;
//           _coloroutline = Colors.white;
//           player.play(AssetSource(widget.note));
//           log("Music");
//         });
//
//         await Future.delayed(Duration(milliseconds: 500));
//
//         setState(() {
//           _coloroutline = widget.colorOutline;
//           _colorCenter = widget.colorCenter;
//         });
//       },
//       child: Container(
//         // height: MediaQuery.of(context).size.height / 8.2,
//         // width: MediaQuery.of(context).size.height / 4.3,
//         height: 100,
//         width: 100,
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.all(Radius.circular(6.0)),
//           gradient: RadialGradient(
//             colors: [_colorCenter, _coloroutline],
//             radius: 0.5,
//           ),
//           boxShadow: [BoxShadow(color: Colors.pink, blurRadius: 5.0)],
//         ),
//       ),
//     );
//   }
// }

// GetX

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   // This widget is the root of your application.
//   @override
//   Widget build(BuildContext context) {
//     return GetMaterialApp(
//       title: 'Flutter Demo',
//       theme: ThemeData(
//
//         colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
//       ),
//       home: const Homescreen(),
//       getPages: [
//         GetPage(name: "/", page: ()=> Homescreen()),
//         GetPage(name: "/screenOne", page: ()=> Screenone())
//       ],
//     );
//   }
// }
