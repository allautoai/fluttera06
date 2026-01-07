import 'package:flutter/material.dart';
//import 'package:myapp4_suma_resta/screens/suma_resta_screen1.dart';
//import 'package:myapp4_suma_resta/screens/suma_resta_screen2.dart';
import 'package:my_widgets2/pantalles/doble_meitat_screen.dart';


//Icones de material
//https://fonts.google.com/icons

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return DobleMeitatScreen();
  }
}
