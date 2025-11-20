import 'package:flutter/material.dart';

class FormPage extends StatefulWidget {
  const FormPage({super.key});

  @override
  State<FormPage> createState() => _FormPageState();
}

class _FormPageState extends State<FormPage> {
  final TextEditingController nameController = TextEditingController();
  String displayName = "";

  void submit() {
    setState(() {
      displayName = nameController.text;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Form Page")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: "Enter your Name"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: submit, child: const Text("Submit")),
            const SizedBox(height: 20),
            Text(
              displayName.isEmpty
                  ? "No name entered yet"
                  : "Hello, $displayName 👋",
              style: const TextStyle(fontSize: 20),
            ),
          ],
        ),
      ),
    );
  }
}
