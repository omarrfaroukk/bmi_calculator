import 'package:bmi_calculator/main.dart';
import 'package:flutter/material.dart';
import 'result_page.dart';

class MyAppState extends State<MyApp> {
  bool isMale= true;
  bool isFemale = false;
  double heightValue = 140;
  double weightValue = 80;
  double ageValue = 18;
  Icon myUpperIcon = const Icon(Icons.man_2_rounded, size: 36);
  static double bmiValue = 0; //static variable to be seen by all other classes in the same folder
  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Builder(
        builder: (context) {
          return Scaffold(
            appBar: AppBar(
              leading: myUpperIcon,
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
            body: Column(
          
              children: [
                const SizedBox(height: 20),
                
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    GestureDetector(
                      onTap: (){       ///  I USED GESTURE DETECTOR AS IT LET ANYWIDGET BE A BUTTON
                        setState(() {
                          myUpperIcon =const Icon(Icons.man_2_rounded, size: 36);
                          isMale = true;
                          isFemale = false;
                        });
                      },
                      child: Container(
                        height: 160,
                        width: 160,
                        decoration: BoxDecoration(
                          color:isMale? Colors.blueGrey[700]:const Color.fromARGB(255, 113, 147, 163),
                          borderRadius:BorderRadius.circular(25),
                          boxShadow: [
                            BoxShadow(offset:isMale?const Offset(4, 4):const Offset(8, 8), color:isMale? const Color.fromARGB(255, 52, 68, 77): const Color.fromARGB(255, 102, 134, 153))
                          ]
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [Icon(Icons.male, size:isMale? 80:60), Text("Male", style: TextStyle(fontFamily: "FjallaOne",fontSize:isMale? 24:18),)],
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap:(){
                        setState(() {
                          myUpperIcon = const Icon(Icons.woman_2_rounded, size: 36);
                          isMale = false;
                          isFemale = true;
                        });
                      }, 
                      child: Container(
                        height: 160,
                        width: 160,
                        decoration: BoxDecoration(
                          color:isFemale? Colors.blueGrey[700]: const Color.fromARGB(255, 113, 147, 163),
                          borderRadius: BorderRadius.circular(25),
                          boxShadow: [
                            BoxShadow(offset: isFemale?const Offset(4, 4):const Offset(8, 8), color: isFemale? const Color.fromARGB(255, 52, 68, 77): const Color.fromARGB(255, 102, 134, 153))
                          ]
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [Icon(Icons.female,size:isFemale? 80:60), Text("Female", style: TextStyle(fontFamily: "FjallaOne",fontSize:isFemale? 24:18),)],
                        ),
                        ),
                    )
          
                  ],
                ),
                const SizedBox(height: 15),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 27.0, vertical: 10),
                  child: Container(
                    height: 180,
                    width: 350,
                    decoration: BoxDecoration(
                      boxShadow:const [
                            BoxShadow(offset:Offset(4, 4),color: Color.fromARGB(255, 52, 68, 77))
                          ],
                      borderRadius: BorderRadius.circular(25),
                      color: const Color.fromARGB(255, 100, 130, 145),
                      ),
                      child: Column(
                        children: [
                          const SizedBox(height:8),
                          const Text("Height" ,style: TextStyle(fontFamily: "FjallaOne",fontSize:22)),
                          const SizedBox(height: 12),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [ //.floor() is used to round the value to the nearest integer
                              Text(heightValue.floor().toString(),style: const TextStyle(fontFamily: "FjallaOne",fontSize: 42)),
                               const SizedBox(width: 5),
                          const Text("cm",style:TextStyle(fontFamily: "FjallaOne",fontSize:30)),
                            
                            ],
                          ),
                         
                          Slider(
                            thumbColor: Colors.blueGrey[800],
                            activeColor: Colors.blueGrey[800],
                            inactiveColor: Colors.blueGrey[600],
                            min: 80,
                            max: 200,
                            value: heightValue,
                            onChanged: (value) {
                              setState(() {
                                heightValue = value;
                              });
                            },
                            ),
                          
                        ],
                      ),
          
                    ),
                ),
                const SizedBox(height: 15),
          
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.blueGrey[500],
                        borderRadius: BorderRadius.circular(25),
                        boxShadow:const [
                          BoxShadow(offset: Offset(4, 4), color: Color.fromARGB(255, 52, 68, 77))
                        ]
                      ),
                      height: 160,
                      width: 160,
                      child: Column(
                        children: [
                          const SizedBox(height: 8),
                          const Text("Weight", style: TextStyle(fontFamily: "FjallaOne",fontSize: 22)),
                          const SizedBox(height: 5),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.end
                            ,mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(weightValue.floor().toString(), style:const TextStyle(fontFamily: "FjallaOne",fontSize: 42)),
                              const SizedBox(width: 5),
                              const Text("kg", style: TextStyle(fontFamily: "FjallaOne",fontSize: 30)),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              IconButton(
                                color: Colors.blueGrey[800],
                                iconSize: 40,
                                onPressed: (){
                                setState(() {
                                  if (weightValue < 150){
                                    weightValue++;
                                  } 
                                    
                                });
                              }, icon: const Icon(Icons.add_circle)),
                              const SizedBox(width: 5),
                              IconButton(
                                color: Colors.blueGrey[800],
                                iconSize: 40,
                                onPressed: (){
                                setState(() {
                                  if (weightValue > 0){
                                    weightValue--;
                                  } 
                                  
                                });
                              }, icon: const Icon(Icons.remove_circle)),
                            ],
                          ) 
                        ],
                      ),
                    ),
                     Container(
                      decoration: BoxDecoration(
                        color: Colors.blueGrey[500],
                        borderRadius: BorderRadius.circular(25),
                        boxShadow: const [
                          BoxShadow(offset: Offset(4, 4), color: Color.fromARGB(255, 52, 68, 77))
                        ]
                      ),
                      height: 160,
                      width: 160,
                      child: Column(
                        children: [
                          const SizedBox(height: 8),
                          const Text("Age", style: TextStyle(fontFamily: "FjallaOne",fontSize: 22)),
                          const SizedBox(height: 5),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(ageValue.floor().toString(), style:const TextStyle(fontFamily: "FjallaOne",fontSize: 42)),
                              const SizedBox(width: 5),
                              const Text("yrs", style: TextStyle(fontFamily: "FjallaOne",fontSize: 30)),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              IconButton(
                                color: Colors.blueGrey[800],
                                iconSize: 40,
                                onPressed: (){
                                setState(() {
                                  if (ageValue < 120){
                                    ageValue++;
                                  }
                                    
                                });
                              }, icon: const Icon(Icons.add_circle)),
                              const SizedBox(width: 5),
                              IconButton(
                                color: Colors.blueGrey[800],
                                iconSize: 40,
                                onPressed: (){
                                setState(() {
                                  if (ageValue >=18){
                                    ageValue--;
                                  }
                                  
                                });
                              }, icon: const Icon(Icons.remove_circle)),
                            ],
                          ) 
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 100),
                GestureDetector(
                  
                  onTap: (){
                    Navigator.push(context,MaterialPageRoute(builder: (context) => const ResultPage()));
                    bmiValue = weightValue/(heightValue/100 * heightValue/100);
                  },
                  child: Container(
                    height: 60,
                    width: 350,
                    decoration: BoxDecoration(
                      color: Colors.blueGrey[800],
                      borderRadius: BorderRadius.circular(25),
                      boxShadow: const [
                        BoxShadow(offset: Offset(6, 6), color: Color.fromARGB(255, 30, 39, 44))
                      ]
                    ),
                    child: const Center(
                      child: Text("Calculate", style: TextStyle(fontFamily: "FjallaOne", fontSize: 24, color: Colors.white)),
                    ),
                  ),
                )
          
          
              ],
            )
          );
        }
      ),
    );
  }
}