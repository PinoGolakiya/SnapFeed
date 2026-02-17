import 'dart:convert';
import 'package:flutter/material.dart';

class FeedCard extends StatelessWidget {
  final String base64;
  final double fixedHeight;

  const FeedCard({
    super.key,
    required this.base64,
    required this.fixedHeight,
  });

  @override
  Widget build(BuildContext context) {
    final bytes = base64Decode(base64);

    return Card(
      elevation: 5,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Container(
        height: fixedHeight,
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.black, // letterbox background for aspect safety
          borderRadius: BorderRadius.circular(16),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Center(
            child: Image.memory(
              bytes,
              fit: BoxFit.contain,
              filterQuality: FilterQuality.high,
              gaplessPlayback: true,
              errorBuilder: (_, __, ___) =>
              const Center(child: Icon(Icons.broken_image, size: 40)),
            ),
          ),
        ),
      ),
    );
  }
}
