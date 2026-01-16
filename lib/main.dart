import 'dart:async';

import 'package:flutter/material.dart';
import 'package:percent_indicator/percent_indicator.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: PomodoroApp(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class PomodoroApp extends StatefulWidget {
  const PomodoroApp({super.key});

  @override
  State<PomodoroApp> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<PomodoroApp> {
  Timer? repeatedFun;
  Duration duration = Duration(minutes: 25);
  bool isRunning = false;

  startTimer() {
    if (isRunning) return;
    isRunning = true;
    repeatedFun = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        duration = Duration(seconds: duration.inSeconds - 1);
        if (duration.inSeconds == 0) {
          repeatedFun!.cancel();
          resetTimer();
        }
      });
    });
  }

  stopTimer() {
    setState(() {
      isRunning = false;
      repeatedFun!.cancel();
    });
  }

  resetTimer() {
    repeatedFun!.cancel();
    setState(() {
      duration = Duration(minutes: 25);
      isRunning = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Pomodoro App", style: TextStyle(fontSize: 27)),
        backgroundColor: Colors.blueGrey,
      ),
      backgroundColor: Colors.blueGrey,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularPercentIndicator(
              radius: 100,
              lineWidth: 10,
              percent: duration.inMinutes / 25,
              animation: true,
              animateFromLastPercent: true,
              animationDuration: 250,
              center: Text(
                "${duration.inMinutes.toString().padLeft(2, "0")}:${duration.inSeconds.remainder(60).toString().padLeft(2, "0")}",
                style: TextStyle(fontSize: 50),
              ),
            ),

            SizedBox(height: 70),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () {
                    if (!isRunning) {
                      startTimer();
                    } else {
                      stopTimer();
                      if (duration.inSeconds == 0) {
                        resetTimer();
                      }
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 40,
                      vertical: 15,
                    ),
                  ),
                  child: Text(
                    !isRunning ? "START" : "STOP",
                    style: const TextStyle(fontSize: 20, color: Colors.white),
                  ),
                ),
                SizedBox(width: 30),
                if (isRunning)
                  ElevatedButton(
                    onPressed: () {
                      resetTimer();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 40,
                        vertical: 15,
                      ),
                    ),
                    child: const Text(
                      "RESET",
                      style: TextStyle(fontSize: 20, color: Colors.white),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
