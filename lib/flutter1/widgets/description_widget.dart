import 'package:flutter/material.dart';

class DescriptionWidget extends StatelessWidget {
  const DescriptionWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(10),
      child: Text(
        "Somos una empresa con gran trayectoria en el mercado acontinuación podras ingresar a nuestro formulario para realizar tu registro.",
        textAlign: TextAlign.center,
      ),
    );
  }
}
