import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../models/quiz_question.dart';
import '../home/interests_selection_screen.dart';
import '../../utils/constants.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  _QuizScreenState createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _currentQuestionIndex = 0;
  final Map<String, int> _interestScores = {
    'Science & Tech': 0,
    'Creative Arts': 0,
    'Community & Social': 0,
    'Business & Innovation': 0,
  };

  final List<QuizQuestion> _questions = [
    QuizQuestion(
      question:
          "What's your go-to activity when you have a day with absolutely no plans?",
      options: {
        'A':
            'Figuring out how a complex gadget works or building something with your hands.',
        'B':
            'Sketching, writing in a journal, or working on a personal art project.',
        'C':
            'Meeting up with friends, organizing a group event, or volunteering.',
        'D':
            'Researching a new topic of interest or analyzing data you\'ve collected.',
      },
      part: 'Part 1: Your Natural Inclinations',
    ),
    QuizQuestion(
      question:
          "If you had an extra two hours every day, how would you spend them?",
      options: {
        'A':
            'Learning a new programming language or mastering a technical skill.',
        'B': 'Taking photos, writing a short story, or composing music.',
        'C': 'Mentoring someone or leading a community project.',
        'D': 'Exploring a new market or creating a plan for a future venture.',
      },
      part: 'Part 1: Your Natural Inclinations',
    ),
    QuizQuestion(
      question:
          "What kind of book or documentary do you find most fascinating?",
      options: {
        'A':
            'A detailed account of an engineering feat or a scientific breakthrough.',
        'B': 'A biography of a famous artist, director, or musician.',
        'C':
            'A story about a leader who built a strong community or a successful team.',
        'D': 'A business case study or a guide on how to build wealth.',
      },
      part: 'Part 1: Your Natural Inclinations',
    ),
    QuizQuestion(
      question: "How do you prefer to solve a problem?",
      options: {
        'A':
            'By breaking it down into logical steps and using a systematic approach.',
        'B': 'By brainstorming creative, unconventional solutions.',
        'C': 'By talking to people and collaborating on a solution.',
        'D':
            'By identifying the core issue and finding a new way to monetize or improve it.',
      },
      part: 'Part 1: Your Natural Inclinations',
    ),
    QuizQuestion(
      question: "What's your biggest pet peeve in a work or school project?",
      options: {
        'A': 'Unclear instructions or inefficient systems.',
        'B':
            'Lack of creative freedom or doing the same thing as everyone else.',
        'C':
            'Poor communication or working with people who don\'t collaborate well.',
        'D': 'Too much structure and not enough room to innovate.',
      },
      part: 'Part 1: Your Natural Inclinations',
    ),
  ];

  void _answerQuestion(String optionKey) {
    if (optionKey == 'A') {
      _interestScores['Science & Tech'] =
          (_interestScores['Science & Tech'] ?? 0) + 1;
    } else if (optionKey == 'B') {
      _interestScores['Creative Arts'] =
          (_interestScores['Creative Arts'] ?? 0) + 1;
    } else if (optionKey == 'C') {
      _interestScores['Community & Social'] =
          (_interestScores['Community & Social'] ?? 0) + 1;
    } else if (optionKey == 'D') {
      _interestScores['Business & Innovation'] =
          (_interestScores['Business & Innovation'] ?? 0) + 1;
    }

    if (_currentQuestionIndex < _questions.length - 1) {
      setState(() {
        _currentQuestionIndex++;
      });
    } else {
      _navigateToResults();
    }
  }

  void _navigateToResults() {
    String topInterest =
        _interestScores.entries.reduce((a, b) => a.value > b.value ? a : b).key;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (context) =>
            InterestsSelectionScreen(initialInterest: topInterest),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final currentQuestion = _questions[_currentQuestionIndex];

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            if (_currentQuestionIndex > 0) {
              setState(() {
                _currentQuestionIndex--;
              });
            } else {
              Navigator.of(context).pop();
            }
          },
        ),
        title: Text(
          'Self-Exploration Quiz',
          style: GoogleFonts.inter(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              currentQuestion.part,
              style: GoogleFonts.inter(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: kPrimaryColor,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '${_currentQuestionIndex + 1}/${_questions.length} Questions',
              style: GoogleFonts.inter(
                fontSize: 14,
                color: kGreyTextColor,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              currentQuestion.question,
              style: GoogleFonts.inter(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: kTextColor,
              ),
            ),
            const SizedBox(height: 24),
            ...currentQuestion.options.entries.map((entry) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: () => _answerQuestion(entry.key),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: kPrimaryColor),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.all(16),
                      foregroundColor: kPrimaryColor,
                      alignment: Alignment.centerLeft,
                    ),
                    child: Text(
                      '${entry.key}. ${entry.value}',
                      style: GoogleFonts.inter(fontSize: 16, color: kTextColor),
                    ),
                  ),
                ),
              );
            }).toList(),
            const Spacer(),
          ],
        ),
      ),
    );
  }
}
