import 'package:flutter/material.dart';

void main() {
  runApp(const GctuCafeApp());
}

class GctuCafeApp extends StatelessWidget {
  const GctuCafeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'GCTU Cafe',
      theme: ThemeData(primarySwatch: Colors.brown),
      home: const HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('GCTU Cafe - Practical A'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Menu'),
            Tab(text: 'Order'),
            Tab(text: 'About'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _menuTab(),
          _orderTab(),
          _aboutTab(),
        ],
      ),
    );
  }

  Widget _menuTab() {
    return ListView(
      children: const [
        ListTile(title: Text('Coffee'), subtitle: Text('GHS 15.00')),
        ListTile(title: Text('Tea'), subtitle: Text('GHS 10.00')),
        ListTile(title: Text('Sandwich'), subtitle: Text('GHS 25.00')),
      ],
    );
  }

  Widget _orderTab() {
    return const Center(child: Text('Place your order here'));
  }

  Widget _aboutTab() {
    return const Center(child: Text('GCTU Cafe App\nPractical A Submission'));
  }
}