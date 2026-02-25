import 'dart:async';

import 'package:calculator_app/WaterTrackerApp/widget_for_WTA/add_water_btn.dart';
import 'package:flutter/material.dart';

class Watertracker extends StatefulWidget {
  const Watertracker({super.key});

  @override
  State<Watertracker> createState() => _WatertrackerState();
}

class _WatertrackerState extends State<Watertracker> {
  int currentInTake = 0;
  final int goal = 5000;
  Timer ? _time;

  void initState(){
    super.initState();
    _time = Timer.periodic(Duration(seconds: 5), (timer){
      if(currentInTake > 0){
        setState(() {
          currentInTake = (currentInTake - 1).clamp(0, goal);
        });
      }
    });
  }

  void waterAdd(int amount){
    setState(() {
      currentInTake = (currentInTake + amount).clamp(0, goal);
    });
  }

  void resetTank(){
    setState(() {
      currentInTake = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    double progress = (currentInTake / goal).clamp(0, 1);
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.lightGreen,

        title: Text('Water Tracker',
        style: TextStyle(
          color: Colors.blue,
          fontSize: 25,
          fontWeight: FontWeight.bold,
        ),
        ),
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              SizedBox(height: 30,),
                Container(
                  padding: EdgeInsets.all(80),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.5),

                        spreadRadius: 8,
                        blurRadius: 2,

                      )
                    ]
                  ),
                  child: Column(
                    children: [
                        Text('Today\'s InTank',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                        ),
                      SizedBox(height: 10,),
                      Text('$currentInTake LTR',
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue,
                        ),
                      )
                      ]
                  )
                ),
              SizedBox(height: 20,),
              Stack(
                  alignment: Alignment.center,
                children: [
                  Container(
                    width: 120,
                    height: 120,
                    child: CircularProgressIndicator(
                    value: progress,
                    backgroundColor: Colors.grey,
                    color: Colors.blue,
                    strokeWidth: 10,
                                  ),
                  ),
                  Text('${(progress*100).toInt()}%',
                    style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                  )
                ]
              ),
              SizedBox(height: 10,),

              Wrap(
                children: [
                  addWaterbtn(amount: 200, onClick: ()=> waterAdd(200),),
                  addWaterbtn(amount: 500, onClick: ()=> waterAdd(500),),
                  addWaterbtn(amount: 1000, onClick: ()=> waterAdd(1000),)
                ],
              ),
              SizedBox(),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                      onPressed: () => resetTank(),
                      child: Text('Reset'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepOrange,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ),
              )

              ]
          )
        ),
      )

    );
  }
}


