import 'package:flutter/material.dart';
import 'dart:async';

class Timers extends StatefulWidget {
  const Timers({super.key});

  @override
  State<Timers> createState() => _TimerState();
}

class _TimerState extends State<Timers> {
  final TextStyle style = const TextStyle(
    fontSize: 40,
  );
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Watch(style: style),
    );
  }
}

class Watch extends StatefulWidget {
  const Watch({
    super.key,
    required this.style,
  });

  final TextStyle style;

  @override
  State<Watch> createState() => _WatchState();
}

//watch

class _WatchState extends State<Watch> {
  int sec = 0;
  int min = 0;
  int hour = 0;
  Duration monDur = const Duration(seconds: 0);
  Timer? record;
  bool isActive = false;
  void reset() {
    record?.cancel();
    setState(() {
      isActive = false;
      monDur = const Duration(seconds: 0);
      sec = 0;
      min = 0;
      hour = 0;
    });
  }

  void stop() {
    record?.cancel();
    isActive = false;
  }

  void start() {
    setState(() {
      isActive = true;
    });
    record = Timer.periodic(const Duration(seconds: 1), (record) {
      final second = monDur.inSeconds + 1;
      monDur = Duration(seconds: second);
      setState(() {
        sec = monDur.inSeconds.remainder(60);
        min = monDur.inMinutes.remainder(60);
        hour = monDur.inHours.remainder(24);
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Expanded(
          flex: 1,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(
                    flex: 1,
                    child: Text(hour.toString().padLeft(2, "0"),
                        style: widget.style, textAlign: TextAlign.center)),
                Expanded(
                    flex: 1,
                    child: Text(":",
                        style: widget.style, textAlign: TextAlign.center)),
                Expanded(
                    flex: 1,
                    child: Text(min.toString().padLeft(2, "0"),
                        style: widget.style, textAlign: TextAlign.center)),
                Expanded(
                    flex: 1,
                    child: Text(":",
                        style: widget.style, textAlign: TextAlign.center)),
                Expanded(
                    flex: 1,
                    child: Text(sec.toString().padLeft(2, "0"),
                        style: widget.style, textAlign: TextAlign.center)),
              ],
            ),
          ),
        ),
        Expanded(
          flex: 1,
          child: Row(
            children: [
              Click(
                  color: isActive ? Colors.red : Colors.lightGreen,
                  text: isActive ? "Stop" : "Start",
                  press: isActive ? stop : start),
              Click(color: Colors.grey.shade600, text: "Restart", press: reset),
            ],
          ),
        )
      ],
    );
  }
}

//button

class Click extends StatelessWidget {
  const Click({
    super.key,
    required this.text,
    required this.color,
    required this.press,
  });
  final String text;
  final Color color;
  final VoidCallback press;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: 1,
      child: Container(
        height: 50,
        width: MediaQuery.of(context).size.width / 2.5,
        alignment: Alignment.center,
        margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
        decoration: BoxDecoration(
            color: color, borderRadius: BorderRadius.circular(30)),
        child: TextButton(
            onPressed: press,
            child: Text(
              text,
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.w600),
            )),
      ),
    );
  }
}
