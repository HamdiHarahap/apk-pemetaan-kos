import 'package:flutter/material.dart';

class FacilityChip extends StatelessWidget {
  final String name;

  const FacilityChip({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return Chip(label: Text(name));
  }
}
