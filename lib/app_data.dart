import 'package:flutter/material.dart';

class AppData extends InheritedWidget {
  const AppData({
    super.key,
    required super.child,
    required this.count,
    required this.increement,
    required this.decreement,
  });
  final int count;
  final Function() increement;
  final Function() decreement;

  static AppData? of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<AppData>();

  @override
  bool updateShouldNotify(covariant AppData oldWidget) {
    return oldWidget.count != count;
  }
}
