import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../main.dart';
import '../models/app_settings.dart';
import 'package:my_med/state/app_state.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var settings = Provider.of<AppState>(context).settings;

    return Scaffold(
      appBar: AppBar(title: const Text("Settings")),
      body: ListView(
        children: [
          // SwitchListTile(
          //   title: const Text("Dark Mode"),
          //   value: settings.theme == 'dark',
          //   onChanged: (value) {
          //     Provider.of<AppState>(context, listen: false).updateSettings(
          //       AppSettings(
          //         language: settings.language,
          //         theme: value ? 'dark' : 'light',
          //         notificationDays: settings.notificationDays,
          //         doNotDisturb: settings.doNotDisturb,
          //       ),
          //     );
          //   },
          // ),

          /*SwitchListTile(
            title: const Text("Do Not Disturb"),
            value: settings.doNotDisturb,
            onChanged: (value) {
              Provider.of<AppState>(context, listen: false).updateSettings(
                AppSettings(
                  language: settings.language,
                  theme: settings.theme,
                  notificationDays: settings.notificationDays,
                  doNotDisturb: value,
                ),
              );
            },
          ),*/
        ],
      ),
    );
  }
}
