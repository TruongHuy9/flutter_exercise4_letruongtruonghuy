import 'package:flutter/material.dart';
import 'dart:isolate';
import 'dart:math';

//////////////////////////////////////////////////////
// FACTORIAL WORKER
//////////////////////////////////////////////////////
void factorialWorker(List<dynamic> args) {
  int n = args[0];
  SendPort sendPort = args[1];

  BigInt result = BigInt.one;

  int step = (n ~/ 20);
  if (step == 0) step = 1;

  for (int i = 1; i <= n; i++) {
    result *= BigInt.from(i);

    if (i % step == 0) {
      sendPort.send(i / n); // progress
    }
  }

  sendPort.send(result); // result
}

//////////////////////////////////////////////////////
// ISOLATE FACTORIAL SCREEN
//////////////////////////////////////////////////////
class IsolateScreen extends StatefulWidget {
  const IsolateScreen({super.key});

  @override
  State<IsolateScreen> createState() => _IsolateScreenState();
}

class _IsolateScreenState extends State<IsolateScreen> {
  String result = "Press button to calculate";
  bool loading = false;
  double progress = 0;

  Future<void> calculate() async {
    setState(() {
      loading = true;
      result = "Calculating...";
      progress = 0;
    });

    ReceivePort receivePort = ReceivePort();

    await Isolate.spawn(factorialWorker, [30000, receivePort.sendPort]);

    receivePort.listen((message) {
      if (message is double) {
        setState(() {
          progress = message;
        });
      } else if (message is BigInt) {
        setState(() {
          loading = false;
          result = " Done!\nDigits: ${message.toString().length}";
        });
        receivePort.close();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      appBar: AppBar(
        title: const Text("Factorial Isolate"),
        backgroundColor: const Color(0xFF1E293B),
      ),
      body: Center(
        child: Container(
          margin: const EdgeInsets.all(20),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: const Color(0xFF1E293B),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.calculate, size: 60, color: Colors.blue),

              const SizedBox(height: 20),

              if (loading) ...[
                LinearProgressIndicator(
                  value: progress,
                  minHeight: 8,
                  borderRadius: BorderRadius.circular(10),
                  backgroundColor: Colors.grey.shade800,
                  color: Colors.blue,
                ),
                const SizedBox(height: 10),
                Text(
                  "${(progress * 100).toInt()}%",
                  style: const TextStyle(color: Colors.white),
                ),
              ] else ...[
                Text(
                  result,
                  style: const TextStyle(color: Colors.white, fontSize: 16),
                  textAlign: TextAlign.center,
                ),
              ],

              const SizedBox(height: 20),

              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  minimumSize: const Size(150, 45),
                ),
                onPressed: calculate,
                icon: const Icon(Icons.play_arrow),
                label: const Text("Start"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

//////////////////////////////////////////////////////
// WORKER RANDOM (CHALLENGE 2)
//////////////////////////////////////////////////////
void worker(SendPort mainSendPort) async {
  final port = ReceivePort();
  mainSendPort.send(port.sendPort);

  port.listen((msg) {
    if (msg == "stop") {
      Isolate.exit();
    }
  });

  final rand = Random();

  while (true) {
    await Future.delayed(const Duration(seconds: 1));
    int number = rand.nextInt(20);
    mainSendPort.send(number);
  }
}

//////////////////////////////////////////////////////
// ISOLATE SUM SCREEN
//////////////////////////////////////////////////////
class IsolateSumScreen extends StatefulWidget {
  const IsolateSumScreen({super.key});

  @override
  State<IsolateSumScreen> createState() => _IsolateSumScreenState();
}

class _IsolateSumScreenState extends State<IsolateSumScreen> {
  ReceivePort? receivePort;
  SendPort? workerSendPort;
  int sum = 0;
  String log = "Press Start";

  void start() async {
    sum = 0;

    receivePort = ReceivePort();

    await Isolate.spawn(worker, receivePort!.sendPort);

    receivePort!.listen((msg) {
      if (msg is SendPort) {
        workerSendPort = msg;
      } else if (msg is int) {
        sum += msg;

        setState(() {
          log = " Received: $msg\n Sum: $sum";
        });

        if (sum > 100) {
          workerSendPort?.send("stop");

          setState(() {
            log += "\n Stopped!";
          });
        }
      }
    });
  }

  @override
  void dispose() {
    receivePort?.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      appBar: AppBar(
        title: const Text("Isolate Sum"),
        backgroundColor: const Color(0xFF1E293B),
      ),
      body: Center(
        child: Container(
          margin: const EdgeInsets.all(20),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: const Color(0xFF1E293B),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.auto_graph, size: 60, color: Colors.green),

              const SizedBox(height: 20),

              Text(
                log,
                style: const TextStyle(color: Colors.white),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 20),

              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  minimumSize: const Size(150, 45),
                ),
                onPressed: start,
                icon: const Icon(Icons.play_arrow),
                label: const Text("Start"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}