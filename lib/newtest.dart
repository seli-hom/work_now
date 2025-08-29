import 'package:flutter/material.dart';

void main(){
  var list = ["James", "Patrick", "Talia", "Mariam"];
  print("Example of anonymous function");
  list.forEach((item){
    print("${list.indexOf(item)} : $item");
  });

  print('Factorial of 5');
print(factorial(5));

print('Fibonacci Series of 5 digits');
fibonacciSeries(5);
}

int factorial (int num){
  if(num<=1){
    return 1;
  }
  else{
    return num*factorial(num - 1);
  }
}

int fibonacciSeries(int num){
  int counter = 0;
  int firstNum = 0;
  int secondNum = 1;
  int thirdNum = 0;
  thirdNum = firstNum + secondNum;
  print('$thirdNum  ');
  firstNum = secondNum;
  secondNum = thirdNum;
  counter++;
  if (counter == num){
    return thirdNum;
  }
  else{
    fibonacciSeries(num-1);

  }
  return thirdNum;
}