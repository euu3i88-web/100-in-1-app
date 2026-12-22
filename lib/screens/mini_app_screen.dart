import 'package:flutter/material.dart';
import '../data/app_catalog.dart';
import '../widgets/tool_panels.dart';

class MiniAppScreen extends StatelessWidget {
  const MiniAppScreen({super.key, required this.app});
  final MiniApp app;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(app.name, maxLines: 1, overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(18, 8, 18, 28),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(22),
                gradient: LinearGradient(colors: [app.accent.withOpacity(.25), app.accent.withOpacity(.07)]),
                border: Border.all(color: app.accent.withOpacity(.35)),
              ),
              child: Row(children: [
                Container(width: 52, height: 52, decoration: BoxDecoration(
                  color: app.accent, borderRadius: BorderRadius.circular(16)),
                  child: Icon(app.icon, color: Colors.white, size: 27)),
                const SizedBox(width: 14),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(app.category, style: TextStyle(color: app.accent, fontSize: 11, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 4),
                  Text(app.description, style: const TextStyle(fontSize: 12, height: 1.35)),
                ])),
              ]),
            ),
            const SizedBox(height: 18),
            ToolPanel(app: app),
            const SizedBox(height: 16),
            const Text('Offline by design', style: TextStyle(fontWeight: FontWeight.w800)),
            const SizedBox(height: 5),
            Text('This tool runs locally on your device. Results are not sent to a server.',
              style: TextStyle(fontSize: 11, color: Theme.of(context).hintColor)),
          ]),
        ),
      ),
    );
  }
}
