import 'package:flutter/material.dart';
import 'package:print_second_quiz/questions_summary/question_identifier.dart';
import 'package:google_fonts/google_fonts.dart';

class SummaryItem extends StatelessWidget {
  const SummaryItem(this.itemData, {super.key});

  final Map<String, Object> itemData;

  @override
  Widget build(BuildContext context) {
    final isCorrectAnswer =
        itemData['user_answer'] == itemData['correct_answer'];

    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          QuestionIdentifier(
            questionIdex: itemData['question_index'] as int,
            isCorrectAnswer: isCorrectAnswer,
          ),
          SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  itemData['question'] as String,
                  style: GoogleFonts.lato(color: Colors.white, fontSize: 14),
                ),
                Text(
                  itemData['user_answer'] as String,
                  style: TextStyle(
                    color: const Color.fromARGB(231, 163, 3, 3),
                    fontSize: 13,
                  ),
                ),
                Text(
                  itemData['correct_answer'] as String,
                  style: TextStyle(
                    color: const Color.fromARGB(255, 22, 166, 37),
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
