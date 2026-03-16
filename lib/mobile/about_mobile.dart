import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

import '../components.dart';

class AboutMobile extends StatefulWidget {
  const AboutMobile({super.key});

  @override
  State<AboutMobile> createState() => _AboutMobileState();
}

class _AboutMobileState extends State<AboutMobile> {




  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        extendBodyBehindAppBar: true,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0.0,
          iconTheme: IconThemeData(size: 35.0, color: Colors.black),
        ),
        endDrawer: DrawersMobile(),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.0),
          child: ListView(
            children: [
              //   Introduction, First Section
              CircleAvatar(
                radius: 117.0,
                backgroundColor: Colors.tealAccent,
                child: CircleAvatar(
                  radius: 113.0,
                  backgroundColor: Colors.black,
                  child: CircleAvatar(
                    radius: 110.0,
                    backgroundColor: Colors.white,
                    backgroundImage: AssetImage("assets/images/image.jpg"),
                  ),
                ),
              ),
              SizedBox(height: 20.0),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SansBold(text: "About me", size: 35.0),
                    SizedBox(height: 10.0),
                    Sans(
                      text:
                          "Hello I'm Jayesh Raghav I specialized  in flutter development",
                      size: 15.0,
                    ),
                    Sans(
                      text:
                          "I strive to ensure astounding performance  with state of ",
                      size: 15.0,
                    ),
                    Sans(
                      text:
                          "the are security for Android, Ios, Web, Mac, Linux",
                      size: 15.0,
                    ),
                    SizedBox(height: 15.0),
                    Wrap(
                      spacing: 7.0,
                      runSpacing: 7.0,
                      children: [
                        tealContainer("Flutter"),
                        tealContainer("Firebase"),
                        tealContainer("Android"),
                        tealContainer("Windows"),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 40.0),

              //   Web development, Second section
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  AnimatedCard(
                    imagePath: "assets/images/webL.png",
                    width: 200.0,
                  ),
                  SizedBox(height: 30.0),
                  SansBold(text: "Web development", size: 20.0),
                  SizedBox(height: 10.0),
                ],
              ),
              Sans(
                text:
                    "I'm here to build your presence online with start of the art web app",
                size: 15.0,
              ),

              //   App development, third section
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: 20.0),
                  AnimatedCard(
                    imagePath: "assets/images/app.png",
                    width: 200.0,
                    reverse: true,
                  ),
                  SizedBox(height: 30.0),
                  SansBold(text: "App development", size: 20.0),
                  SizedBox(height: 10.0),
                ],
              ),
              Sans(
                text:
                    "Do you need a high-performance, responsive and beautiful app? Don't worry, I've got you covered. ",
                size: 15.0,
              ),

              //   Back end development, forth section
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: 20.0),
                  AnimatedCard(
                    imagePath: "assets/images/firebase.png",
                    width: 200.0,

                  ),
                  SizedBox(height: 30.0),
                  SansBold(text: "Back-end development", size: 20.0),
                  SizedBox(height: 10.0),
                ],
              ),
              Sans(
                text:
                "Do you want your back-end to be highly scalable and secure? Let's have a conversation on how I can help you with that.",
                size: 15.0,
              ),
              SizedBox(height: 20.0,)
            ],
          ),
        ),
      ),
    );
  }
}
