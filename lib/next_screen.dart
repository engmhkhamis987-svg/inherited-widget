import 'package:flutter/material.dart';
import 'package:inhereted_widget/app_data.dart';

class NextScreen extends StatelessWidget {
  const NextScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appData = context.dependOnInheritedWidgetOfExactType<AppData>()!;
    return Scaffold(
      appBar: AppBar(),
      body: Center(child: Text("${appData.count}")),
    );
  }
}
