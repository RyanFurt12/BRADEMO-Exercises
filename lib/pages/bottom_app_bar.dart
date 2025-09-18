import 'package:flutter/material.dart';

class BottomAppBarDemo extends StatefulWidget {
  const BottomAppBarDemo({super.key});

  @override
  _BottomAppBarDemoState createState() => _BottomAppBarDemoState();
}

class _BottomAppBarDemoState extends State<BottomAppBarDemo> {
  int _selectedIndex = 2;
  bool _fabExpanded = false;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
      _fabExpanded = false;
    });
  }

  void _toggleFabMenu() {
    setState(() {
      _fabExpanded = !_fabExpanded;
    });
  }

  Widget _buildFabMenu() {
    if (!_fabExpanded) return const SizedBox.shrink();

    return Align(
      alignment: Alignment.bottomCenter,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 100), // altura acima do FAB
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            FloatingActionButton(
              mini: true,
              heroTag: "btn1",
              onPressed: () {},
              child: const Icon(Icons.message),
            ),
            const SizedBox(height: 10),
            FloatingActionButton(
              mini: true,
              heroTag: "btn2",
              onPressed: () {},
              child: const Icon(Icons.email),
            ),
            const SizedBox(height: 10),
            FloatingActionButton(
              mini: true,
              heroTag: "btn3",
              onPressed: () {},
              child: const Icon(Icons.phone),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('BottomAppBar with FAB'),
      ),
      body: Stack(
        children: [
          Center(
            child: Text(
              'TAB: ${_selectedIndex + 1}',
              style: const TextStyle(fontSize: 24),
            ),
          ),
          _buildFabMenu(),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _toggleFabMenu,
        child: const Icon(Icons.add),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        child: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          currentIndex: _selectedIndex,
          onTap: _onItemTapped,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.layers), label: 'This'),
            BottomNavigationBarItem(icon: Icon(Icons.apps), label: 'Is'),
            BottomNavigationBarItem(icon: Icon(Icons.table_chart), label: 'A'),
            BottomNavigationBarItem(icon: Icon(Icons.accessible), label: 'Bottom'),
            BottomNavigationBarItem(icon: Icon(Icons.accessible), label: 'Bar'),
          ],
        ),
      ),
    );
  }
}