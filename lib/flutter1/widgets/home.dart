import 'package:flutter/material.dart';
import 'title_widget.dart';
import 'description_widget.dart';
import 'image_widget.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Finance Secure")),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const TitleWidget(),
          const ImageWidget(),
          const DescriptionWidget(),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              Navigator.pushNamed(context, '/form');
            },
            child: const Text("Ir al formulario"),
          ),
        ],
      ),
    );
  }
}
