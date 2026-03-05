import 'package:flutter/material.dart';
import 'package:flutter_kin_cake_kun/views/splash_screen_ui.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(
    Flutterkincakekun(),
  );
}

class Flutterkincakekun extends StatefulWidget {
  const Flutterkincakekun({super.key});

  @override
  State<Flutterkincakekun> createState() => _FlutterkincakekunState();
}

class _FlutterkincakekunState extends State<Flutterkincakekun> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreenUi(),
      theme: ThemeData(
          textTheme: GoogleFonts.kanitTextTheme(
        Theme.of(context).textTheme,
      )),
    );
  }
}
