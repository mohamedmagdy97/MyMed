import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../state/app_state.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppState>(context, listen: false);

    return Scaffold(
      body: PageView(
        children: [
          _buildPage(
            title: "Welcome!",
            description: "Manage your medicines easily.",
            icon: Icons.medical_services,
          ),
          _buildPage(
            title: "Reminders",
            description: "Get notified before expiry.",
            icon: Icons.notifications,
          ),
          _buildPage(
            title: "Stay Organized",
            description: "Track your medicines in one place.",
            icon: Icons.check_circle,
            button: ElevatedButton(
              onPressed: () {
                appState.completeOnboarding();
              },
              child: const Text("Get Started"),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPage({
    required String title,
    required String description,
    required IconData icon,
    Widget? button,
  }) {
    return Container(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 120, color: Colors.blue),
          const SizedBox(height: 32),
          Text(title, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          Text(description, textAlign: TextAlign.center, style: const TextStyle(fontSize: 16)),
          const SizedBox(height: 32),
          if (button != null) button,
        ],
      ),
    );
  }
}
