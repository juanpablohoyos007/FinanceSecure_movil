import 'package:flutter/material.dart';

class ImageWidget extends StatelessWidget {
  const ImageWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Image.network(
      'https://img.freepik.com/vector-premium/imagen-vectorial-icono-seguridad-bancaria-puede-utilizar-banca_120816-187860.jpg',
      height: 150,
    );
  }
}
