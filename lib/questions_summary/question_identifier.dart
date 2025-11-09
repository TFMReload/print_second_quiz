import 'package:flutter/material.dart';

class QuestionIdentifier extends StatelessWidget {
  const QuestionIdentifier({
    super.key,
    required this.questionIdex,
    required this.isCorrectAnswer,
  });

  final int questionIdex;
  final bool isCorrectAnswer;

  @override
  Widget build(BuildContext context) {
    final quesntionNumber = questionIdex + 1;
    return Container(
      height: 30,
      width: 30,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: isCorrectAnswer
            ? const Color.fromARGB(255, 22, 166, 37)
            : const Color.fromARGB(231, 163, 3, 3),
        //borderRadius: BorderRadius.circular(100),
      ),
      child: Text(
        quesntionNumber.toString(),
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
    );
  }
}
