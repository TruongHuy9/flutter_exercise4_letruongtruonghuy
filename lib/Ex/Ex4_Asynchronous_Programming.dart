import 'package:flutter/material.dart';

class AsyncScreen extends StatefulWidget {
  const AsyncScreen({super.key});

  @override
  State<AsyncScreen> createState() => _AsyncScreenState();
}

class _AsyncScreenState extends State<AsyncScreen> {
  String text = "Loading user...";
  bool loading = true;

  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    await Future.delayed(const Duration(seconds: 3));
    setState(() {
      text = "User loaded successfully!";
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      appBar: AppBar(
        title: const Text("Async Demo"),
        backgroundColor: const Color(0xFF1E293B),
      ),
      body: Center(
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 400),
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: const Color(0xFF1E293B),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                blurRadius: 10,
                color: Colors.black.withOpacity(0.3),
                offset: const Offset(0, 5),
              )
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // LOADING / DONE ICON
              if (loading)
                const CircularProgressIndicator(
                  color: Colors.blue,
                )
              else
                const Icon(
                  Icons.check_circle,
                  color: Colors.green,
                  size: 60,
                ),

              const SizedBox(height: 20),

              // TEXT
              Text(
                text,
                style: const TextStyle(
                  fontSize: 18,
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 20),

              // BUTTON RELOAD
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  minimumSize: const Size(120, 40),
                ),
                onPressed: () {
                  setState(() {
                    loading = true;
                    text = "Loading user...";
                  });
                  load();
                },
                child: const Text("Reload"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}