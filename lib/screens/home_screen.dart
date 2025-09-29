import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:my_med/screens/add_medicine_screen.dart';
import '../state/app_state.dart';
import '../models/medicine.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppState>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Medicines")),
      body: appState.medicines.isEmpty
          ? const Center(child: Text("No medicines added yet."))
          : ListView.builder(
              itemCount: appState.medicines.length,
              itemBuilder: (context, index) {
                final medicine = appState.medicines[index];
                return Dismissible(
                  key: ValueKey(medicine.id),
                  background: Container(
                    color: Colors.red,
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: const Icon(Icons.delete, color: Colors.white),
                  ),
                  direction: DismissDirection.endToStart,
                  onDismissed: (_) {
                    appState.removeMedicine(medicine.id);
                  },
                  child: ListTile(
                    title: Text(medicine.name),
                    subtitle: Text(medicine.dosage),
                    onTap: () {
                      // TODO: Navigate to medicine details
                    },
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddMedicineScreen()),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
