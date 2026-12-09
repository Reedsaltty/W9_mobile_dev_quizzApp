import 'package:flutter/material.dart';

import '../../widgets/app_button.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key, required this.onReStartPressed, required this.answerList});

  final VoidCallback onReStartPressed;
  final List<String> answerList;
  int get score => 10; // To be replaced with actual score logic

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "You got $score !",
            style: const TextStyle(fontSize: 25, color: Colors.white),
          ),

          const SizedBox(height: 30),
for(var answer in answerList)Text(answer),
          AppButton(
            "Restart Quiz",
            onTap: onReStartPressed,
            icon: Icons.restart_alt,
          ),
        ],
      ),
    );
  }
}
