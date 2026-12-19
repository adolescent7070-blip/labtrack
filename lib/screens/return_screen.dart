
import 'package:flutter/material.dart';
import '../models/app_data.dart';
import '../models/borrowing.dart';

class ReturnScreen extends StatefulWidget {
  const ReturnScreen({super.key});

  @override
  State<ReturnScreen> createState() => _ReturnScreenState();
}

class _ReturnScreenState extends State<ReturnScreen> {
  void showReturnDialog(Borrowing record) {
    final formKey = GlobalKey<FormState>();
    final goodController = TextEditingController();
    final damagedController = TextEditingController();

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Return Equipment'),
          content: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('Student: ${record.studentName}'),
                Text('Equipment: ${record.equipmentName}'),
                Text('Outstanding: ${record.outstandingQuantity}'),
                const SizedBox(height: 15),

                TextFormField(
                  controller: goodController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Returned in Good Condition',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    final good = int.tryParse(value?.trim() ?? '');

                    if (good == null || good < 0) {
                      return 'Enter zero or a positive number';
                    }

                    return null;
                  },
                ),
                const SizedBox(height: 12),

                TextFormField(
                  controller: damagedController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Returned Damaged',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    final damaged = int.tryParse(value?.trim() ?? '');

                    if (damaged == null || damaged < 0) {
                      return 'Enter zero or a positive number';
                    }

                    return null;
                  },
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
                goodController.dispose();
                damagedController.dispose();
              },
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                if (!formKey.currentState!.validate()) {
                  return;
                }

                final good = int.parse(goodController.text.trim());
                final damaged = int.parse(damagedController.text.trim());
                final totalReturned = good + damaged;

                if (totalReturned <= 0) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Enter a return quantity.'),
                    ),
                  );
                  return;
                }

                if (totalReturned > record.outstandingQuantity) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        'Return quantity cannot exceed outstanding quantity.',
                      ),
                    ),
                  );
                  return;
                }

                final equipmentIndex = AppData.equipmentList.indexWhere(
                  (item) => item.name == record.equipmentName,
                );

                if (equipmentIndex == -1) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Equipment record not found.'),
                    ),
                  );
                  return;
                }

                final equipment = AppData.equipmentList[equipmentIndex];

                setState(() {
                  record.returnedGood += good;
                  record.returnedDamaged += damaged;

                  AppData.equipmentList[equipmentIndex] =
                      equipment.copyWith(
                    availableQuantity: equipment.availableQuantity + good,
                    damagedQuantity: equipment.damagedQuantity + damaged,
                  );
                });

                Navigator.pop(dialogContext);
                goodController.dispose();
                damagedController.dispose();

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Equipment return recorded successfully.'),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF0D1B2A),
                foregroundColor: Colors.white,
              ),
              child: const Text('Save Return'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final activeRecords = AppData.borrowingList
        .where((record) => !record.isReturned)
        .toList();

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Return Equipment',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color(0xFF0D1B2A),
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Manage equipment returned by students.',
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 18),

          Expanded(
            child: activeRecords.isEmpty
                ? const Center(
                    child: Text(
                      'No active borrowing records.',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey,
                      ),
                    ),
                  )
                : ListView.builder(
                    itemCount: activeRecords.length,
                    itemBuilder: (context, index) {
                      final record = activeRecords[index];

                      return Card(
                        color: Colors.white,
                        margin: const EdgeInsets.only(bottom: 12),
                        child: ListTile(
                          contentPadding: const EdgeInsets.all(14),
                          leading: const CircleAvatar(
                            backgroundColor: Color(0xFFE5F5F2),
                            child: Icon(
                              Icons.assignment_return_outlined,
                              color: Color(0xFF0D1B2A),
                            ),
                          ),
                          title: Text(
                            record.equipmentName,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          subtitle: Padding(
                            padding: const EdgeInsets.only(top: 8),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Student: ${record.studentName}'),
                                Text('Registration: ${record.registrationNumber}'),
                                Text('Borrowed: ${record.quantityBorrowed}'),
                                Text('Outstanding: ${record.outstandingQuantity}'),
                                Text(
                                  'Due: ${record.expectedReturnDate.day}/${record.expectedReturnDate.month}/${record.expectedReturnDate.year}',
                                ),
                              ],
                            ),
                          ),
                          trailing: IconButton(
                            icon: const Icon(
                              Icons.assignment_return,
                              color: Color(0xFF3AB5A0),
                            ),
                            tooltip: 'Record Return',
                            onPressed: () => showReturnDialog(record),
                          ),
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
