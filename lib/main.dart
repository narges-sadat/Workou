import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(workout()
    );
}
class workout extends StatefulWidget {
  const workout({super.key});
  @override
  State<workout> createState() => _workoutState();
}
class _workoutState extends State<workout> {
  int questionNu=0;
  int Number=1;
  List<String>Excersize=[
    'run',
    'jump',
    'tredmile',
    'jumper',
    'write'
  ];
  Color mycolor=Colors.cyanAccent;
  late void click = {
    setState(() {
      Number++;
      questionNu++;
      mycolor=Color((Random().nextDouble()*0xFFFFFF).toInt()).withOpacity(1);
    }),
};
  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      debugShowCheckedModeBanner:false,
      home: SafeArea(
        child: Scaffold(
          backgroundColor: mycolor,
          appBar: AppBar(
            title: Center(
              child: Text('my random app',
                style: TextStyle(
                    fontSize: 22
                ),
              ),
            ),
          ),
          body: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('wokout $Number',
              style: TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.bold
              ),
              ),
              Text(Excersize[questionNu],
                style: TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.bold
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8,horizontal: 12),
                child: ElevatedButton(
                    onPressed: (){
                      click;
                      },
                    child:Text('press me to do workout',
                      style:TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.normal
                      ),
                    )
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
