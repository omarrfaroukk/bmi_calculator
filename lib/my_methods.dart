import 'package:flutter/material.dart';

class MyMethods{
  
  //created those methods in order to know which text will appear when i calculat
  //and also the a method that returns a color according to the bmi , 
  //they are all static so they can be seen and used in other classes 
  //they all take the bmiValue and are used in the result page 

  static String getCategory(double bmiValue){ 
    String categ = "";
    if (bmiValue<16.0){
      categ = "Severe Thinness";
    } else if (bmiValue>=16.0 && bmiValue<17.0){
      categ = "Moderate Thinness";
    } else if (bmiValue>=17.0 && bmiValue<18.5){
      categ = "Mild Thinness";
    } else if (bmiValue>=18.5 && bmiValue<25.0){
      categ = "Normal";
    } else if (bmiValue>=25.0 && bmiValue<30.0){
      categ = "Overweight";
    } else if (bmiValue>=30.0 && bmiValue<35.0){
      categ = "Obese Class I";
    } else if (bmiValue>=35.0 && bmiValue<40.0){
      categ = "Obese Class II";
    } else {
      categ = "Obese Class III";
    }
    return categ;
  }

  static Color getColor(double bmiValue){
    Color color = Colors.white;
    if (bmiValue<16.0){
      color = Colors.red;
    } else if (bmiValue>=16.0 && bmiValue<17.0){
      color = Colors.orange;
    } else if (bmiValue>=17.0 && bmiValue<18.5){
      color = Colors.yellow;
    } else if (bmiValue>=18.5 && bmiValue<25.0){
      color = Colors.green;
    } else if (bmiValue>=25.0 && bmiValue<30.0){
      color = Colors.yellow;
    } else if (bmiValue>=30.0 && bmiValue<35.0){
      color = Colors.orange;
    } else if (bmiValue>=35.0 && bmiValue<40.0){
      color = const Color.fromARGB(255, 250, 116, 83);
    } else {
      color = const Color.fromARGB(255, 255, 0, 0);
    }
     
    return color;
  
  }

  static String getMessage(bmiValue){
    String message = "";
    if (bmiValue<16.0){
      message = "You are severely underweight. Please consult a healthcare provider.";
    } else if (bmiValue>=16.0 && bmiValue<17.0){
      message = "You are moderately underweight. Consider a balanced diet.";
    } else if (bmiValue>=17.0 && bmiValue<18.5){
      message = "You are mildly underweight. A nutritious diet is recommended.";
    } else if (bmiValue>=18.5 && bmiValue<25.0){
      message = "You have a normal weight. Keep up the good work!";
    } else if (bmiValue>=25.0 && bmiValue<30.0){
      message = "You are overweight. Regular exercise and a healthy diet can help.";
    } else if (bmiValue>=30.0 && bmiValue<35.0){
      message = "You are obese class I. It's advisable to seek medical advice.";
    } else if (bmiValue>=35.0 && bmiValue<40.0){
      message = "You are obese class II. Please consult a healthcare provider.";
    } else {
      message = "You are obese class III. Immediate medical attention is recommended.";
    }
    return message;
  }

}