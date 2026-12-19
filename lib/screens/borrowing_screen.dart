
import 'package:flutter/material.dart';
import '../models/app_data.dart';
import '../models/borrowing.dart';
import '../models/equipment.dart';

class BorrowingScreen extends StatefulWidget {
  const BorrowingScreen({super.key});

  @override
  State<BorrowingScreen> createState() => _BorrowingScreenState();
}

class _BorrowingScreenState extends State<BorrowingScreen> {
  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final registrationController = TextEditingController();
  final quantityController = TextEditingController();

  Equipment? selectedEquipment;
  DateTime borrowingDate = DateTime.now();
  DateTime expectedReturnDate = DateTime.now().add(
    const Duration(days: 7),
  );

  @override
  void dispose() {
    nameController.dispose();
    registrationController.dispose();
    quantityController.dispose();
    super.dispose();
  }

  Future<void> selectReturnDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: expectedReturnDate,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );

    if (date != null) {
      setState(() {
        expectedReturnDate = date;
      });
    }
  }

  void borrowEquipment() {
    if (!formKey.currentState!.validate()) {
      return;
    }

    if (selectedEquipment == null) {
      return;
    }

    final quantity = int.parse(quantityController.text.trim());

    final index = AppData.equipmentList.indexOf(selectedEquipment!);

    if (index == -1) {
      return;
    }

    final equipment = AppData.equipmentList[index];

    if (quantity > equipment.availableQuantity) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Not enough equipment available.'),
        ),
      );
      return;
    }

    final record = Borrowing(
      studentName: nameController.text.trim(),
      registrationNumber: registrationController.text.trim(),
      equipmentName: equipment.name,
      quantityBorrowed: quantity,
      borrowingDate: borrowingDate,
      expectedReturnDate: expectedReturnDate,
    );

    setState(() {
      AppData.equipmentList[index] = equipment.copyWith(
        availableQuantity: equipment.availableQuantity - quantity,
      );

      AppData.borrowingList.add(record);
    });

    nameController.clear();
    registrationController.clear();
    quantityController.clear();

    setState(() {
      selectedEquipment = null;
      borrowingDate = DateTime.now();
      expectedReturnDate = DateTime.now().add(
        const Duration(days: 7),
      );
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Equipment borrowed successfully.'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final availableEquipment = AppData.equipmentList
        .where((item) => item.availableQuantity > 0)
        .toList();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Borrow Equipment',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF0D1B2A),
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Record equipment borrowed by a student.',
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 20),

            TextFormField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: 'Student Name',
                prefixIcon: Icon(Icons.person_outline),
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Enter student name';
                }
                return null;
              },
            ),
            const SizedBox(height: 14),

            TextFormField(
              controller: registrationController,
              decoration: const InputDecoration(
                labelText: 'Registration Number',
                prefixIcon: Icon(Icons.badge_outlined),
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Enter registration number';
                }
                return null;
              },
            ),
            const SizedBox(height: 14),

            DropdownButtonFormField<Equipment>(
              value: selectedEquipment,
              isExpanded: true,
              decoration: const InputDecoration(
                labelText: 'Select Equipment',
                prefixIcon: Icon(Icons.inventory_2_outlined),
                border: OutlineInputBorder(),
              ),
              items: availableEquipment.map((item) {
                return DropdownMenuItem<Equipment>(
                  value: item,
                  child: Text(
                    '${item.name} (${item.availableQuantity} available)',
                  ),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  selectedEquipment = value;
                });
              },
              validator: (value) {
                if (value == null) {
                  return 'Select equipment';
                }
                return null;
              },
            ),
            const SizedBox(height: 14),

            TextFormField(
              controller: quantityController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Quantity',
                prefixIcon: Icon(Icons.numbers),
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                final quantity = int.tryParse(value?.trim() ?? '');

                if (quantity == null || quantity <= 0) {
                  return 'Enter a positive quantity';
                }

                if (selectedEquipment != null &&
                    quantity > selectedEquipment!.availableQuantity) {
                  return 'Only ${selectedEquipment!.availableQuantity} available';
                }

                return null;
              },
            ),
            const SizedBox(height: 14),

            Card(
              color: Colors.white,
              child: ListTile(
                leading: const Icon(
                  Icons.calendar_today,
                  color: Color(0xFF3AB5A0),
                ),
                title: const Text('Borrowing Date'),
                subtitle: Text(
                  '${borrowingDate.day}/${borrowingDate.month}/${borrowingDate.year}',
                ),
              ),
            ),

            Card(
              color: Colors.white,
              child: ListTile(
                leading: const Icon(
                  Icons.event_available,
                  color: Color(0xFF3AB5A0),
                ),
                title: const Text('Expected Return Date'),
                subtitle: Text(
                  '${expectedReturnDate.day}/${expectedReturnDate.month}/${expectedReturnDate.year}',
                ),
                trailing: IconButton(
                  icon: const Icon(Icons.edit_calendar),
                  onPressed: selectReturnDate,
                ),
              ),
            ),
            const SizedBox(height: 18),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: borrowEquipment,
                icon: const Icon(Icons.assignment_turned_in),
                label: const Text('Record Borrowing'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0D1B2A),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.all(15),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
