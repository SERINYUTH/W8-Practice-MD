import 'package:flutter/material.dart';

enum AppTabs { red, green, blue }

class RedScreen extends StatelessWidget {
  const RedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.red,
      child: const Center(child: Text("Red Screen")),
    );
  }
}

class BlueScreen extends StatelessWidget {
  const BlueScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.blue,
      child: const Center(child: Text("Blue Screen")),
    );
  }
}

class GreenScreen extends StatelessWidget {
  const GreenScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.green,
      child: const Center(child: Text("Green Screen")),
    );
  }
}

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  AppTabs _currentTab = AppTabs.red;
  AppTabs get currentTab => _currentTab;

  void _selectTab(AppTabs tab) {
    setState(() {
      _currentTab = tab;
    });
  }

  Widget get content {
    switch (_currentTab) {
      case AppTabs.red:
        return const RedScreen();
      case AppTabs.blue:
        return const BlueScreen();
      case AppTabs.green:
        return const GreenScreen();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tabs navigation")),
      body: content,
      bottomNavigationBar: BottomAppBar(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            IconButton(
              icon: const Icon(Icons.home),
              color: currentTab == AppTabs.red ? Colors.red : Colors.grey,
              onPressed: () => _selectTab(AppTabs.red),
            ),
            IconButton(
              icon: const Icon(Icons.home),
              color: currentTab == AppTabs.blue ? Colors.blue : Colors.grey,
              onPressed: () => _selectTab(AppTabs.blue),
            ),
            IconButton(
              icon: const Icon(Icons.home),
              color: currentTab == AppTabs.green ? Colors.green : Colors.grey,
              onPressed: () => _selectTab(AppTabs.green),
            ),
          ],
        ),
      ),
    );
  }
}

void main() {
  runApp(const MaterialApp(debugShowCheckedModeBanner: false, home: App()));
}
