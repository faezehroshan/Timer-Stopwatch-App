import 'dart:async';
import 'package:numberpicker/numberpicker.dart';
import 'package:flutter/material.dart';
import 'timer.dart';

class Numpick extends StatefulWidget {
  const Numpick({super.key});

  @override
  State<Numpick> createState() => _NumpickState();
}

class _NumpickState extends State<Numpick> {
  final TextStyle style = TextStyle(fontSize: 40, color: Colors.blue.shade900);
  int secvalue = 0;
  int minvalue = 0;
  int hourvalue = 0;

  double progress = 1;
  bool isActive = false;
  Timer? timer;
  Duration timeset = const Duration();
  Duration inital = const Duration();
  void reset() {
    timer?.cancel();
    setState(() {
      isActive = false;
      progress = 1;
      secvalue = 0;
      minvalue = 0;
      hourvalue = 0;
    });
  }

  void start() {
    setState(() {
      isActive = true;
      timeset =
          Duration(hours: hourvalue, minutes: minvalue, seconds: secvalue);
    });
    secvalue = timeset.inSeconds.remainder(60);
    minvalue = timeset.inMinutes.remainder(60);
    hourvalue = timeset.inHours.remainder(60);
    inital = timeset;
    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      final second = timeset.inSeconds - 1;
      if (second < 0) {
        reset();
      } else {
        setState(() {
          timeset = Duration(seconds: second);
          progress = timeset.inSeconds / inital.inSeconds;
          secvalue = timeset.inSeconds.remainder(60);
          minvalue = timeset.inMinutes.remainder(60);
          hourvalue = timeset.inHours.remainder(60);
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            const SizedBox(
              height: 50,
            ),
            isActive
                ? Center(
                    child: SizedBox(
                      height: 350,
                      width: 350,
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          CircularProgressIndicator(
                            value: progress,
                            color: Colors.blue.shade900,
                            backgroundColor: Colors.blue.shade400,
                          ),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Expanded(
                                  flex: 1,
                                  child: Text(
                                    hourvalue.toString().padLeft(2, "0"),
                                    style: style,
                                    textAlign: TextAlign.center,
                                  )),
                              Expanded(
                                  flex: 1,
                                  child: Text(":",
                                      style: style,
                                      textAlign: TextAlign.center)),
                              Expanded(
                                  flex: 1,
                                  child: Text(
                                      minvalue.toString().padLeft(2, "0"),
                                      style: style,
                                      textAlign: TextAlign.center)),
                              Expanded(
                                  flex: 1,
                                  child: Text(":",
                                      style: style,
                                      textAlign: TextAlign.center)),
                              Expanded(
                                  flex: 1,
                                  child: Text(
                                      secvalue.toString().padLeft(2, "0"),
                                      style: style,
                                      textAlign: TextAlign.center)),
                            ],
                          ),
                        ],
                      ),
                    ),
                  )
                : Expanded(
                    flex: 1,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Expanded(
                          flex: 1,
                          child: NumberPicker(
                              minValue: 0,
                              maxValue: 59,
                              value: hourvalue,
                              onChanged: (value) {
                                setState(() {
                                  hourvalue = value;
                                });
                              }),
                        ),
                        Expanded(
                          flex: 1,
                          child: NumberPicker(
                              minValue: 0,
                              maxValue: 59,
                              value: minvalue,
                              onChanged: (value) {
                                setState(() {
                                  minvalue = value;
                                });
                              }),
                        ),
                        Expanded(
                          flex: 1,
                          child: NumberPicker(
                              minValue: 0,
                              maxValue: 59,
                              value: secvalue,
                              onChanged: (value) {
                                setState(() {
                                  secvalue = value;
                                });
                              }),
                        ),
                      ],
                    ),
                  ),
            Expanded(
              flex: 1,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    height: 50,
                    width: MediaQuery.of(context).size.width / 2.5,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                        color:
                            isActive ? Colors.grey.shade700 : Colors.lightGreen,
                        borderRadius: BorderRadius.circular(30)),
                    child: TextButton(
                        onPressed: isActive ? reset : start,
                        child: Text(
                          isActive ? "Reset" : "Start",
                          style: const TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight: FontWeight.w600),
                        )),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
