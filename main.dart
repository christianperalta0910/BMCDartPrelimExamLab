import 'dart:io';

void main () {
/// This program is for the student grade calculator

    const minimumGrade = 60.0;  /* Lahat ng ito ay para sa computation*/
    const maximumGrade = 100.0;
    const assignmentWeight = 0.2;
    const midtermWeight = 0.3;
    const finalExamWeight = 0.5;



    stdout.write("Enter your name: "); //Line para sa pag enter ng name
    String? name = stdin.readLineSync();

try {  

    stdout.write("Enter your Assignment Score: "); //Enter ng assignment score
    double? assignment = double.parse(stdin.readLineSync()!);
    
    stdout.write("Enter your Midterm Score: "); //Enter ng midterm score
    double? midterm = double.parse(stdin.readLineSync()!);
    
    stdout.write("Enter your Final Exam Score: "); //Enter ng Final Exam score
    double? finals = double.parse(stdin.readLineSync()!);



    // Pag calculate sa final grade using the weights
  double finalGrade = (assignment *assignmentWeight) + (midterm * midtermWeight) + (finals * finalExamWeight);
  
  String? message;

  if (finalGrade <= minimumGrade ) { /*This line ay para madeterming if failed ba ang Final grade or passed */
    message = "Failed";
  } else if (finalGrade <= maximumGrade){
    message = "Passed";
  }

  /// Dito naman is icacall niya isa isa then mag aappear yung mga ininput mong grades and yung final grades mo 
  print("== FINAL OUTPUT ==");    
  print("Student Name: ${name}");
  print("Assignment Score: ${assignment}");  
  print("MidtermScore: ${midterm}");
  print("Final Exam Score: ${finals}");
  print("Final Grade: ${finalGrade}");
  print("YOUR REMARKS: ${message}");

  } catch (e) {
    print("Error: Please enter a valid decimal number.");  // cinacatch nya kung may invalid number, if invalid mag eexit sa program.
 }

}
