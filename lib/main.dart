import 'package:flutter/material.dart';
import 'dart:math';

class Quote {
  String text;
  Quote(this.text);

  @override
  String toString() {
    return text;
  }
}

class MotivatorController {
  final List<Quote> _quotes = [
    Quote("Believe in yourself!"),
    Quote("Every day is a second chance."),
    Quote("Stay positive, work hard."),
    Quote("Your limitation—it’s only your imagination."),
    Quote("Push yourself, because no one else is going to do it for you."),
  ];

  Quote getRandomQuote() {
    final random = Random();
    return _quotes[random.nextInt(_quotes.length)];
  }
}

void main() => runApp(const MotivatorApp());

class MotivatorApp extends StatelessWidget {
  const MotivatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MotivatorPage(),
    );
  }
}

class MotivatorPage extends StatefulWidget {
  const MotivatorPage({super.key});

  @override
  State<MotivatorPage> createState() => _MotivatorPageState();
}

class _MotivatorPageState extends State<MotivatorPage> {
  final MotivatorController controller = MotivatorController();
  String displayedText = "Press the button for motivation!";

  void updateQuote() {
    setState(() {
      displayedText = controller.getRandomQuote().toString();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Daily Motivator (Revised)"),
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                displayedText,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 24),
              ),
              const SizedBox(height: 40),
              ElevatedButton(
                onPressed: updateQuote,
                child: const Text("Get Motivated"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
