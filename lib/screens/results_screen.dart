import 'package:flutter/material.dart';
import 'package:print_second_quiz/data/questions.dart';
import 'package:print_second_quiz/questions_summary/question_summary.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:print_second_quiz/screens/history_screen.dart';

class ResultsScreen extends StatefulWidget {
  const ResultsScreen({
    super.key,
    required this.chosenAnswers,
    required this.onRestart,
  });

  final List<String> chosenAnswers;
  final Function() onRestart;

  @override
  State<ResultsScreen> createState() => _ResultsScreenState();
}

class _ResultsScreenState extends State<ResultsScreen> {
  List<Map<String, Object>> get summaryData {
    final List<Map<String, Object>> summary = [];

    for (var i = 0; i < widget.chosenAnswers.length; i++) {
      summary.add({
        'question_index': i,
        'question': questions[i].text,
        'correct_answer': questions[i].answers[0],
        'user_answer': widget.chosenAnswers[i],
      });
    }
    return summary;
  }

  @override
  Widget build(BuildContext context) {
    final numTotalQuestions = questions.length;
    final numCorrectQuestions = summaryData
        .where((data) => data['user_answer'] == data['correct_answer'])
        .length;

    return SizedBox(
      width: double.infinity,
      child: Container(
        margin: const EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'You answered $numCorrectQuestions out of $numTotalQuestions questions corretctly!',
              style: GoogleFonts.lato(
                color: const Color.fromARGB(255, 224, 39, 39),
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),
            QuestionSummary(summaryData),
            ElevatedButton.icon(
              onPressed: widget.onRestart,
              label: Text('Restart Quiz!'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 112, 2, 132),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(40),
                ),
                padding: const EdgeInsets.symmetric(
                  vertical: 10,
                  horizontal: 40,
                ),
              ),
              icon: Icon(Icons.refresh),
            ),
            ElevatedButton.icon(
              onPressed: () {
                final nowTime = DateTime.now();
                int numCorrectAnswers = numCorrectQuestions;
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (ctx) => HistoryScreen(numCorrectAnswers, nowTime),
                  ),
                );
              },
              label: Text('Save Results'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 112, 2, 132),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(40),
                ),
                padding: const EdgeInsets.symmetric(
                  vertical: 10,
                  horizontal: 40,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
