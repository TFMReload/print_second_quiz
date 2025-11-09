import 'package:flutter/material.dart';
import 'package:print_second_quiz/screens/history_screen.dart';
import 'package:google_fonts/google_fonts.dart';

class StartScreen extends StatelessWidget {
  const StartScreen({
    required this.startQuiz,
    required this.historyScreen,
    super.key,
  });

  final void Function() startQuiz;
  final void Function() historyScreen;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        spacing: 20,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Just some quiz',
            style: GoogleFonts.lato(
              color: const Color.fromARGB(255, 135, 16, 178),
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          ElevatedButton.icon(
            onPressed: startQuiz,

            label: Text('Start Quiz'),
            icon: Icon(Icons.arrow_forward),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color.fromARGB(255, 112, 2, 132),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(40),
              ),
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 40),
            ),
          ),
          ElevatedButton.icon(
            onPressed: //historyScreen,
            () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (ctx) => HistoryScreen(null, null)),
              );
            },
            label: Text('History'),
            icon: Icon(Icons.book),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color.fromARGB(255, 112, 2, 132),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(40),
              ),
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 40),
            ),
          ),
        ],
      ),
    );
  }
}
