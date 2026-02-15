import 'package:flutter/material.dart';
import 'package:inhereted_widget/app_data.dart';

class CounterProvider extends StatefulWidget {
  const CounterProvider({super.key, required this.child});
  final Widget child;

  @override
  State<CounterProvider> createState() => _CounterProviderState();
}

class _CounterProviderState extends State<CounterProvider> {
  int _counter = 0;
  void _increement() {
    setState(() {
      _counter++;
    });
  }

  void _decreement() {
    setState(() {
      _counter--;
    });
  }

  @override
  Widget build(BuildContext context) {
    return AppData(
      count: _counter,
      increement: _increement,
      decreement: _decreement,
      child: widget.child,
    );
  }
}
