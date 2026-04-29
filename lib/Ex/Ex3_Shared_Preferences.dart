import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PrefScreen extends StatefulWidget {
  const PrefScreen({super.key});

  @override
  State<PrefScreen> createState() => _PrefScreenState();
}

class _PrefScreenState extends State<PrefScreen> {
  final nameCtrl = TextEditingController();
  final ageCtrl = TextEditingController();
  final emailCtrl = TextEditingController();

  String result = "";

  void showMsg(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  Future<void> save() async {
    String name = nameCtrl.text.trim();
    String age = ageCtrl.text.trim();
    String email = emailCtrl.text.trim();

    if (name.isEmpty || age.isEmpty || email.isEmpty) {
      showMsg("Please fill all fields");
      return;
    }

    if (!email.endsWith("@gmail.com")) {
      showMsg("Email must end with @gmail.com");
      return;
    }

    if (int.tryParse(age) == null) {
      showMsg("Age must be a number");
      return;
    }

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("name", name);
    await prefs.setString("age", age);
    await prefs.setString("email", email);
    await prefs.setString("time", DateTime.now().toString());

    showMsg("Saved successfully!");
  }

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();

    setState(() {
      result =
          "👤 Name: ${prefs.getString("name") ?? "No data"}\n"
          "🎂 Age: ${prefs.getString("age") ?? "-"}\n"
          "📧 Email: ${prefs.getString("email") ?? "-"}\n"
          "⏱ Time: ${prefs.getString("time") ?? "-"}";
    });
  }

  Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();

    setState(() {
      result = "Cleared!";
    });

    showMsg("Data cleared");
  }

Widget inputField(String label, IconData icon, TextEditingController ctrl) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: TextField(
      controller: ctrl,

      style: const TextStyle(color: Colors.white), // 🔥 chữ nhập

      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Colors.white70), // 🔥 label

        prefixIcon: Icon(icon, color: Colors.white70),

        enabledBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Colors.white30),
          borderRadius: BorderRadius.circular(12),
        ),

        focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Colors.blue),
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    ),
  );
}

  Widget button(String text, VoidCallback onPressed, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          minimumSize: const Size(double.infinity, 45),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        onPressed: onPressed,
        child: Text(text),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      appBar: AppBar(
        title: const Text("Shared Preferences"),
        backgroundColor: const Color(0xFF1E293B),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // FORM CARD
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF1E293B),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  inputField("Name", Icons.person, nameCtrl),
                  inputField("Age", Icons.cake, ageCtrl),
                  inputField("Email", Icons.email, emailCtrl),

                  button("Save", save, Colors.green),
                  button("Show", load, Colors.blue),
                  button("Clear", clear, Colors.red),
                ],
              ),
            ),

            const SizedBox(height: 20),

            
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF1E293B),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text(
                result.isEmpty ? "No data yet" : result,
                style: const TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}