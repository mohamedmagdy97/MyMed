import 'package:flutter/material.dart';
import '../models/medicine.dart';

class MedicineDetailsScreen extends StatelessWidget {
  final Medicine medicine;

  const MedicineDetailsScreen({super.key, required this.medicine});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(medicine.name)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Dosage: ${medicine.dosage}",
                style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 10),
            Text("Manufacturer: ${medicine.name}"),
            const SizedBox(height: 10),
            Text("Notes: ${medicine.id}"),
            const SizedBox(height: 10),
            Text("Date Added: ${medicine.name}"),
          ],
        ),
      ),
    );
  }
}
