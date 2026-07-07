import 'package:flutter/material.dart';

void main() => runApp(const GCTUCafeApp());

class GCTUCafeApp extends StatelessWidget {
  const GCTUCafeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'GCTU Cafe', // Changed from CampusCafé
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.orange),
      home: const CafePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MenuItem {
  final String name;
  final double price;
  const MenuItem(this.name, this.price);
}

class CafePage extends StatefulWidget {
  const CafePage({super.key});
  @override
  State<CafePage> createState() => _CafePageState();
}

class _CafePageState extends State<CafePage> {
  final List<MenuItem> _menu = const [
    MenuItem('Jollof Rice', 25.00),
    MenuItem('Waakye', 20.00),
    MenuItem('Banku & Tilapia', 35.00),
    MenuItem('Sobolo', 8.00),
    MenuItem('Water', 3.00),
  ];

  final Map<String, int> _cart = {};
  String _search = '';

  double get _total => _cart.entries.fold(
      0,
      (sum, e) =>
          sum +
          e.value *
              _menu.firstWhere((m) => m.name == e.key,
                      orElse: () => const MenuItem('', 0))
                 .price);

  int get _itemCount => _cart.values.fold(0, (a, b) => a + b);

  void _add(String name) => setState(() => _cart[name] = (_cart[name]?? 0) + 1);
  void _remove(String name) => setState(() {
        if (_cart.containsKey(name)) {
          _cart[name] = _cart[name]! - 1;
          if (_cart[name]! <= 0) _cart.remove(name);
        }
      });

  void _clearCart() {
    setState(() => _cart.clear());
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Order cleared')), // Challenge 2: SnackBar
    );
  }

  @override
  Widget build(BuildContext context) {
    final filteredMenu = _menu
       .where((item) =>
            item.name.toLowerCase().contains(_search.toLowerCase()))
       .toList();

    return Scaffold(
      appBar: AppBar(
        title: Text('GCTU Cafe'), // Changed from CampusCafé
        actions: [
          // Challenge 1: Badge with item count
          Stack(
            alignment: Alignment.center,
            children: [
              IconButton(icon: const Icon(Icons.shopping_cart), onPressed: () {}),
              if (_itemCount > 0)
                Positioned(
                  right: 8,
                  top: 8,
                  child: Container(
                    padding: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                        color: Colors.red, borderRadius: BorderRadius.circular(10)),
                    constraints: const BoxConstraints(minWidth: 16, minHeight: 16),
                    child: Text('$_itemCount',
                        style: const TextStyle(color: Colors.white, fontSize: 10),
                        textAlign: TextAlign.center),
                  ),
                )
            ],
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline),
            tooltip: 'Clear',
            onPressed: _clearCart,
          )
        ],
      ),
      body: Column(
        children: [
          // Challenge 3: Search Bar
          Padding(
            padding: const EdgeInsets.all(8),
            child: TextField(
              decoration: const InputDecoration(
                  hintText: 'Search menu...',
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder()),
              onChanged: (v) => setState(() => _search = v),
            ),
          ),
          Expanded(
            child: ListView(
              children: filteredMenu
                 .map((item) => MenuTile(
                        item: item,
                        qty: _cart[item.name]?? 0,
                        onAdd: () => _add(item.name),
                        onRemove: () => _remove(item.name),
                      ))
                 .toList(),
            ),
          ),
          // Challenge 4: Extracted widget
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.orange.shade50,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('TOTAL:', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                Text('GHS ${_total.toStringAsFixed(2)}',
                    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              ],
            ),
          )
        ],
      ),
    );
  }
}

// Challenge 4: Extracted widget
class MenuTile extends StatelessWidget {
  final MenuItem item;
  final int qty;
  final VoidCallback onAdd;
  final VoidCallback onRemove;
  const MenuTile(
      {super.key,
      required this.item,
      required this.qty,
      required this.onAdd,
      required this.onRemove});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(item.name),
      subtitle: Text('GHS ${item.price.toStringAsFixed(2)}'),
      trailing: Row(mainAxisSize: MainAxisSize.min, children: [
        IconButton(icon: const Icon(Icons.remove), onPressed: onRemove),
        Text('$qty'),
        IconButton(icon: const Icon(Icons.add), onPressed: onAdd),
      ]),
    );
  }
}