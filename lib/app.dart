import 'package:flutter/material.dart';

import 'MoneyManagementApp/money_management_app.dart';
import 'ProductListAPPAPI/screen/product_list_app.dart';
import 'ToDoApp/to_do_app.dart';
import 'WaterTrackerApp/WaterTracker.dart';
import 'calculator_app.dart';
import 'home_button.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.lightGreen,

        title: Center(
          child: Text('Home',
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
              Padding(
                padding: const EdgeInsets.all(30.0),
                child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),

                    ),
                  child: Column(
                    children: [
                      Column(
                        children:  [
                          HomeButton(
                            title: "Calculator App",
                            page: CalculatorApp(),
                          ),
                          HomeButton(
                            title: "Water Tracker App",
                            page: Watertracker(),
                          ),
                          HomeButton(
                            title: "Money Management",
                            page: MoneyManagementApp(),
                          ),
                          HomeButton(
                            title: "To Do App",
                            page: ToDoApp(),
                          ),
                          HomeButton(
                            title: "Product List",
                            page: ProductListApp(),
                          ),
                        ],
                      )

                    ],
                  ),

                ),
              )
            ]
        ),
      ),

    );
  }
}
