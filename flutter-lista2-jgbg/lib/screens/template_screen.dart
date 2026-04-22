import 'package:flutter/material.dart';

class TemplateScreen extends StatelessWidget {
  final String title;
  final Widget body;

  const TemplateScreen({
    super.key,
    required this.title,
    required this.body
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
      ),
      body: Center(
        child: body
      ),
    );
  }
}