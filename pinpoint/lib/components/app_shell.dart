import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AppShell extends StatefulWidget {
  final StatefulNavigationShell appShell;
  final GoRouterState state;

  const AppShell({required this.appShell, required this.state, super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {

  int currentPageIndex = 0;

  String _getHeaderTitle(String location) {
    if (location.startsWith('/map')) return 'Pinpoint';
    if (location.startsWith('/contacts')) return 'Contacts';
    if (location.startsWith('/settings')) return 'Settings';
    return 'Pinpoint';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_getHeaderTitle(widget.state.matchedLocation), style: TextStyle(fontWeight: FontWeight.bold),),
      ),
      body: widget.appShell,
      bottomNavigationBar: NavigationBar(
        destinations: const [
          NavigationDestination(icon: Icon(Icons.map), label: "Map"),
          NavigationDestination(icon: Icon(Icons.people), label: "Contacts"),
          NavigationDestination(icon: Icon(Icons.settings), label: "Settings"),
        ],
        labelBehavior: .onlyShowSelected,
        selectedIndex: widget.appShell.currentIndex,
        onDestinationSelected: (int index) {
          widget.appShell.goBranch(index);
        },
      ),
    );
  }
}