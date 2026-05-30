import 'package:flutter/material.dart';
import 'package:pinpoint/router/app_router.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const Pinpoint());
}

class Pinpoint extends StatelessWidget {
  const Pinpoint({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Pinpoint',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.blueAccent, dynamicSchemeVariant: .fidelity),
        useMaterial3: true
      ),
      routerConfig: appRouter,
    );
  }
}
