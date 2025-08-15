import 'package:flutter/material.dart';
import 'bmi_calc.dart';
import 'my_methods.dart';

class ResultPage extends StatefulWidget {
  const ResultPage({super.key});

  @override
  State<ResultPage> createState() => ResultPageState();
}

class ResultPageState extends State<ResultPage> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          leading: IconButton(icon:const Icon(Icons.arrow_back_rounded), onPressed: () {
            Navigator.pop(context);
          },),
              toolbarHeight: 70,
              centerTitle: true,
              title:const Text(
                'BMI Calculator',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 27,
                  fontFamily: "FjallaOne",
                  ),
                ),
              backgroundColor: Colors.blueGrey[800],
              ),
        backgroundColor: Colors.blueGrey[900],
        body:Center(
          child: Column(
            children: [
              const SizedBox(height: 70),
              const Text("Your result", 
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 40,
                  fontFamily: "FjallaOne",
                ),
              ),
              const SizedBox(height: 40),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  height: 460,
                  width: 380,
                  decoration:BoxDecoration(
                     color:Colors.blueGrey[700],
                     borderRadius:const BorderRadius.all(Radius.circular(20)),
                  ),
                 child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(MyMethods.getCategory(MyAppState.bmiValue), //using the method from MyMethods class to get the category
                        style: TextStyle(
                          color: MyMethods.getColor(MyAppState.bmiValue),
                          fontSize: 44,
                          fontFamily: "FjallaOne",
                        ),
                      ),

                      const SizedBox(height:15 ),
                      Text(
                        MyAppState.bmiValue.toStringAsFixed(1), //method used to round the value to one decimal place
                        style: const TextStyle( 
                          color: Colors.white, //using the method from MyMethods class to get the color
                          fontSize: 80,
                          fontFamily: "FjallaOne",
                        ),
                      ),
                      const SizedBox(height: 15),
                      Text(
                        textAlign: TextAlign.center,
                        MyMethods.getMessage(MyAppState.bmiValue), //using the method from MyMethods class to get the message
                        style: const TextStyle(
                          color: Color.fromARGB(255, 196, 196, 196),
                          fontSize: 20,
                          fontFamily: "FjallaOne",
                        ),
                      ),
                      
                    ],
                  )),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}