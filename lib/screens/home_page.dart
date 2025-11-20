import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        bool isWide = constraints.maxWidth > 600;

        return Scaffold(
          appBar: AppBar(title: const Text("Home Page")),
          body: Center(
            child: isWide
                ? Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildButton(context, " Counter Page", "/counter"),
                      const SizedBox(width: 50),
                      _buildButton(context, " Form Page", "/form"),
                    ],
                  )
                : Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildButton(context, " Counter Page", "/counter"),
                      const SizedBox(width: 20),
                      _buildButton(context, " Form Page", "/form"),
                    ],
                  ),
          ),
        );
      },
    );
  }
}

Widget _buildButton(BuildContext context, String text, String route) {
  return ElevatedButton(
    onPressed: () => Navigator.pushNamed(context, route),
    child: Text(text),
  );
}
