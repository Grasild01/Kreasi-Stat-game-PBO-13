import 'package:flutter/material.dart';
import '../data/Extension_data.dart';
import '../data/Models_data.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late Player player;
  final Inventory<dynamic> inventory = Inventory<dynamic>();

  @override
  void initState() {
    super.initState();

    player = Player(name: "Hero", hp: 100, attack: 20);

    // Tambah berbagai item generik
    inventory.addItem(
      Item<int>(name: "Health Potion", value: 25, type: "potion"),
    );
    inventory.addItem(
      Item<double>(name: "Attack Buff", value: 0.3, type: "buff"),
    );
    inventory.addItem(
      Item<String>(name: "Sword", value: "rare", type: "weapon"),
    );
  }

  void useItem(Item item) {
    setState(() {
      player.applyItem(item);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Menggunakan ${item.name}!"),
        backgroundColor: Colors.green,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  Widget _buildStatCard(
    String title,
    String value,
    Color color,
    IconData icon,
  ) {
    return Container(
      width: 120,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[900],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3), width: 1),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 8),
          Text(
            title,
            style: TextStyle(
              color: Colors.grey[400],
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              color: color,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildItemCard(Item item, int index) {
    Color getItemColor(String type) {
      switch (type) {
        case "potion":
          return Colors.green;
        case "buff":
          return Colors.orange;
        case "weapon":
          return Colors.blue;
        default:
          return Colors.purple;
      }
    }

    IconData getItemIcon(String type) {
      switch (type) {
        case "potion":
          return Icons.local_drink;
        case "buff":
          return Icons.auto_awesome;
        case "weapon":
          return Icons.bolt;
        default:
          return Icons.star;
      }
    }

    final itemColor = getItemColor(item.type);
    final itemIcon = getItemIcon(item.type);

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [itemColor.withOpacity(0.1), itemColor.withOpacity(0.05)],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: itemColor.withOpacity(0.3), width: 1),
      ),
      child: ListTile(
        leading: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: itemColor.withOpacity(0.2),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: itemColor.withOpacity(0.4), width: 2),
          ),
          child: Icon(itemIcon, color: itemColor, size: 24),
        ),
        title: Text(
          item.name,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        subtitle: Text(
          item.displayInfo,
          style: TextStyle(color: Colors.grey[400], fontSize: 12),
        ),
        trailing: Container(
          height: 40,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [itemColor, itemColor.withOpacity(0.7)],
            ),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: itemColor.withOpacity(0.3),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: ElevatedButton(
            onPressed: () => useItem(item),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.transparent,
              shadowColor: Colors.transparent,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16),
            ),
            child: const Text(
              "USE",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[850],
      appBar: AppBar(
        title: const Text(
          "RPG INVENTORY",
          style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.5),
        ),
        centerTitle: true,
        backgroundColor: Colors.grey[900],
        elevation: 0,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Colors.blue[800]!, Colors.purple[800]!],
            ),
          ),
        ),
      ),
      body: Column(
        children: [
          // Player Stats Section
          Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Colors.grey[900]!, Colors.grey[850]!],
              ),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.3),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              children: [
                // Player Name
                Text(
                  player.name.toUpperCase(),
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: 2,
                  ),
                ),
                const SizedBox(height: 16),

                // Stats Grid
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildStatCard(
                      "HP",
                      "${player.hp}",
                      Colors.red,
                      Icons.favorite,
                    ),
                    _buildStatCard(
                      "ATTACK",
                      "${player.attack}",
                      Colors.orange,
                      Icons.bolt,
                    ),
                    _buildStatCard("LEVEL", "1", Colors.blue, Icons.star),
                  ],
                ),
              ],
            ),
          ),

          // Inventory Header
          Container(
            width: double.infinity,
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.purple[800]!.withOpacity(0.8),
                  Colors.blue[800]!.withOpacity(0.8),
                ],
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Text(
              "INVENTORY",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
                letterSpacing: 2,
              ),
            ),
          ),

          // Inventory List
          Expanded(
            child: Container(
              margin: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.grey[900]!.withOpacity(0.5),
                borderRadius: BorderRadius.circular(16),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: ListView.builder(
                  itemCount: inventory.items.length,
                  itemBuilder: (context, index) {
                    final item = inventory.items[index];
                    return _buildItemCard(item, index);
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
