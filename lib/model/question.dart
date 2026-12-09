import 'package:flutter/material.dart';

class Question {
  final int id;
  final String title;
  final List<String> possibleAnswers;
  final String goodAnswer;

  const Question({
    required this.id,
    required this.title,
    required this.possibleAnswers,
    required this.goodAnswer, 
  });



  
}
