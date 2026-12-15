
import 'package:flutter/material.dart';
import '../models/equipment.dart';

class InventoryScreen extends StatelessWidget {
  const InventoryScreen({super.key});

  static final List<Equipment> equipmentList = [
    Equipment(
      name: 'Arduino Uno',
      category: 'Microcontrollers',
      totalQuantity: 20,
      availableQuantity: 15,
      damagedQuantity: 1,
      location: 'Cabinet A',
      description: 'Arduino Uno development boards.',
    ),
    Equipment(
      name: 'Breadboard',
      category: 'Components',
      totalQuantity: 30,
      availableQuantity: 24,
      damagedQuantity: 2,
      location: 'Cabinet B',
      description: 'Solderless breadboards for circuits.',
    ),
    Equipment(
      name: 'Ultrasonic Sensor',
      category: 'Sensors',
      totalQuantity: 15,
      availableQuantity: 10,
      damagedQuantity: 1,
      location: 'Cabinet C',
      description: 'HC-SR04 ultrasonic distance sensors.',
    ),
    Equipment(
      name: 'Multimeter',
      category: 'Instruments',
      totalQuantity: 10,
      availableQuantity: 7,
      damagedQuantity: 1,
      location: 'Cabinet D',
      description: 'Digital electrical measuring devices.',
    ),
    Equipment(
      name: 'Jumper Wires',
      category: 'Components',
      totalQuantity: 50,
      availableQuantity: 35,
      damagedQuantity: 0,
      location: 'Cabinet B',
      description: 'Male to male jumper wires.',
    ),
  ];

  void showDetails(BuildContext context, Equipment item) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(item.name),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Category: ${item.category}'),
              Text('Total Quantity: ${item.totalQuantity}'),
              Text('Available: ${item.availableQuantity}'),
              Text('Borrowed: ${item.borrowedQuantity}'),
              Text('Damaged: ${item.damagedQuantity}'),
              Text('Location: ${item.location}'),
              const SizedBox(height: 10),
              Text(item.description),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Equipment Inventory',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Manage and view laboratory equipment',
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: ListView.builder(
              itemCount: equipmentList.length,
              itemBuilder: (context, index) {
                final item = equipmentList[index];

                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(12),
                    leading: const CircleAvatar(
                      child: Icon(Icons.science),
                    ),
                    title: Text(
                      item.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(item.category),
                          const SizedBox(height: 5),
                          Text('Available: ${item.availableQuantity}'),
                          Text('Total: ${item.totalQuantity}'),
                          Text('Location: ${item.location}'),
                        ],
                      ),
                    ),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () => showDetails(context, item),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
