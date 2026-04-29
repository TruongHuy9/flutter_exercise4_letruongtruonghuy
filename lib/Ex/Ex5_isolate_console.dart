import 'dart:isolate';
import 'dart:math';

void worker(SendPort mainSendPort) async {
  final port = ReceivePort();
  mainSendPort.send(port.sendPort);

  port.listen((msg) {
    if (msg == "stop") {
      print("Worker stopped");
      Isolate.exit();
    }
  });

  final rand = Random();

  while (true) {
    await Future.delayed(Duration(seconds: 1));
    mainSendPort.send(rand.nextInt(20));
  }
}

void main() async {
  ReceivePort receivePort = ReceivePort();
  await Isolate.spawn(worker, receivePort.sendPort);

  SendPort? sendPort;
  int sum = 0;

  receivePort.listen((msg) {
    if (msg is SendPort) {
      sendPort = msg;
    } else if (msg is int) {
      sum += msg;
      print("Received: $msg | Sum: $sum");

      if (sum > 100) {
        sendPort?.send("stop");
      }
    }
  });
}