import 'package:flutter/material.dart';

class DobleMeitatScreen extends StatefulWidget {
  //@override
  //State<SumaRestaScreen2> createState() => _SumaRestaScreen2State();

  @override
  State<DobleMeitatScreen> createState() {
    return _DobleMeitatScreenState();
  }
}

class _DobleMeitatScreenState extends State<DobleMeitatScreen> {
  double valorActual = 1.0;

  void onDoble() {
    valorActual = valorActual * 2;
    setState(() {});
  }

  void onMeitat() {
    valorActual = valorActual / 2;
    setState(() {});
  }

  void onInit() {
    valorActual = 1.0;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Doble i Meitat per Adam Durcenka'),
          centerTitle: true,
        ),
        body: Center(
          //child: Text('Hello World!'),
          child: Column(
            //mainAxisAligment és el centrat prncipal.
            //En ser una columna, farà que el seu contingut es centri
            //verticalment a la pantalla.
            //El seu valor per defecte és start.
            mainAxisAlignment: MainAxisAlignment.center,

            //crossAxisAliment és el centrat secundari
            //En ser una columna, fa referència al centrat horitzontal,
            // però no el de la pantalla, sinó en relació al widget més ample
            //inclòs en aquesta columna
            // Per defecte és center.

            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text('Prem el botó que vulguis',
                  style: TextStyle(fontSize: 30)),
              Text('Valor actual: $valorActual',
                  style: TextStyle(fontSize: 20)),
            ],
          ),
        ),

        //Amb floatingActionButtonLocation indiquem on apareix
        //el botó.
        //Per defecte, el seu valor és endFloat.
        floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
        floatingActionButton: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FloatingActionButton(
              onPressed: onMeitat,
              child: const Icon(Icons.swipe_down),
              tooltip: 'Meitat',
              backgroundColor: Colors.redAccent,
              foregroundColor: Colors.white,
            ),
            SizedBox(width: 15),
            FloatingActionButton(
              onPressed: onInit,
              child: const Icon(Icons.circle_outlined),
              tooltip: 'Inicialitzar',
              backgroundColor: Colors.yellowAccent,
              foregroundColor: Colors.black,
            ),
            SizedBox(width: 15),
            FloatingActionButton(
              onPressed: onDoble,
              child: const Icon(Icons.swipe_up),
              tooltip: 'Doble',
              backgroundColor: Colors.blueAccent,
              foregroundColor: Colors.white,
            ),
          ],
        ),
      ),
    );
  }
}
