import '../models/app_data.dart';
import 'package:flutter/material.dart';
import '../models/equipment.dart';

class InventoryScreen extends StatefulWidget {
  const InventoryScreen({super.key});

  @override
  State<InventoryScreen> createState() => _InventoryScreenState();
}

class _InventoryScreenState extends State<InventoryScreen> {
  List<Equipment> get equipmentList => AppData.equipmentList;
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

  final TextEditingController searchController = TextEditingController();

  String selectedCategory = 'All Categories';

  List<String> get categories {
    final list = equipmentList
        .map((item) => item.category)
        .toSet()
        .toList();

    list.sort();

    return ['All Categories', ...list];
  }

  List<Equipment> get filteredEquipment {
    return equipmentList.where((item) {
      final searchMatch = item.name
          .toLowerCase()
          .contains(searchController.text.toLowerCase().trim());

      final categoryMatch = selectedCategory == 'All Categories' ||
          item.category == selectedCategory;

      return searchMatch && categoryMatch;
    }).toList();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  Future<void> addEquipment() async {
    final result = await showDialog<Equipment>(
      context: context,
      builder: (context) => const EquipmentFormDialog(),
    );

    if (result != null) {
      setState(() {
        equipmentList.add(result);
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Equipment added successfully')),
      );
    }
  }

  Future<void> editEquipment(int index) async {
    final item = equipmentList[index];

    final result = await showDialog<Equipment>(
      context: context,
      builder: (context) => EquipmentFormDialog(
        equipment: item,
      ),
    );

    if (result != null) {
      setState(() {
        equipmentList[index] = result;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Equipment updated successfully')),
      );
    }
  }

  Future<void> deleteEquipment(int index) async {
    final item = equipmentList[index];

    if (item.borrowedQuantity > 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Cannot delete equipment while items are borrowed.',
          ),
        ),
      );
      return;
    }

    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Delete Equipment'),
          content: Text(
            'Are you sure you want to delete ${item.name}?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Delete'),
            ),
          ],
        );
      },
    );

    if (confirm == true) {
      setState(() {
        equipmentList.removeAt(index);
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Equipment deleted successfully')),
      );
    }
  }

  void showDetails(Equipment item) {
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
    final displayedEquipment = filteredEquipment;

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
              color: Color(0xFF0D1B2A),
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Manage and view laboratory equipment',
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 16),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: addEquipment,
              icon: const Icon(Icons.add),
              label: const Text('Add Equipment'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF0D1B2A),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.all(14),
              ),
            ),
          ),

          const SizedBox(height: 16),

          TextField(
            controller: searchController,
            onChanged: (value) {
              setState(() {});
            },
            decoration: InputDecoration(
              hintText: 'Search equipment by name...',
              prefixIcon: const Icon(Icons.search),
              suffixIcon: searchController.text.isEmpty
                  ? null
                  : IconButton(
                      icon: const Icon(Icons.clear),
                      onPressed: () {
                        searchController.clear();
                        setState(() {});
                      },
                    ),
              border: const OutlineInputBorder(),
            ),
          ),

          const SizedBox(height: 12),

          DropdownButtonFormField<String>(
            value: selectedCategory,
            decoration: const InputDecoration(
              labelText: 'Filter by Category',
              prefixIcon: Icon(Icons.category_outlined),
              border: OutlineInputBorder(),
            ),
            items: categories.map((category) {
              return DropdownMenuItem(
                value: category,
                child: Text(category),
              );
            }).toList(),
            onChanged: (value) {
              if (value != null) {
                setState(() {
                  selectedCategory = value;
                });
              }
            },
          ),

          const SizedBox(height: 12),

          Text(
            'Showing ${displayedEquipment.length} of ${equipmentList.length} items',
            style: const TextStyle(
              color: Colors.grey,
              fontWeight: FontWeight.w500,
            ),
          ),

          const SizedBox(height: 8),

          Expanded(
            child: displayedEquipment.isEmpty
                ? const Center(
                    child: Text(
                      'No equipment found.',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey,
                      ),
                    ),
                  )
                : ListView.builder(
                    itemCount: displayedEquipment.length,
                    itemBuilder: (context, index) {
                      final item = displayedEquipment[index];
                      final originalIndex = equipmentList.indexOf(item);

                      return Card(
                        color: Colors.white,
                        margin: const EdgeInsets.only(bottom: 12),
                        child: ListTile(
                          contentPadding: const EdgeInsets.all(12),
                          leading: const CircleAvatar(
                            backgroundColor: Color(0xFFE5F5F2),
                            child: Icon(
                              Icons.science,
                              color: Color(0xFF0D1B2A),
                            ),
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
                                Text('Total: ${item.totalQuantity}'),
                                Text('Available: ${item.availableQuantity}'),
                                Text('Damaged: ${item.damagedQuantity}'),
                                Text('Location: ${item.location}'),
                              ],
                            ),
                          ),
                          trailing: Wrap(
                            spacing: 0,
                            children: [
                              IconButton(
                                tooltip: 'Edit',
                                icon: const Icon(
                                  Icons.edit_outlined,
                                  color: Color(0xFF0D1B2A),
                                ),
                                onPressed: () => editEquipment(originalIndex),
                              ),
                              IconButton(
                                tooltip: 'Delete',
                                icon: const Icon(
                                  Icons.delete_outline,
                                  color: Colors.red,
                                ),
                                onPressed: () => deleteEquipment(originalIndex),
                              ),
                            ],
                          ),
                          onTap: () => showDetails(item),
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

class EquipmentFormDialog extends StatefulWidget {
  final Equipment? equipment;

  const EquipmentFormDialog({
    super.key,
    this.equipment,
  });

  @override
  State<EquipmentFormDialog> createState() => _EquipmentFormDialogState();
}

class _EquipmentFormDialogState extends State<EquipmentFormDialog> {
  final formKey = GlobalKey<FormState>();

  late TextEditingController nameController;
  late TextEditingController categoryController;
  late TextEditingController quantityController;
  late TextEditingController locationController;
  late TextEditingController descriptionController;

  int get borrowedQuantity =>
      widget.equipment?.borrowedQuantity ?? 0;

  int get damagedQuantity =>
      widget.equipment?.damagedQuantity ?? 0;

  @override
  void initState() {
    super.initState();

    final item = widget.equipment;

    nameController = TextEditingController(text: item?.name ?? '');
    categoryController = TextEditingController(text: item?.category ?? '');
    quantityController = TextEditingController(
      text: item?.totalQuantity.toString() ?? '',
    );
    locationController = TextEditingController(text: item?.location ?? '');
    descriptionController = TextEditingController(
      text: item?.description ?? '',
    );
  }

  @override
  void dispose() {
    nameController.dispose();
    categoryController.dispose();
    quantityController.dispose();
    locationController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  void saveEquipment() {
    if (!formKey.currentState!.validate()) {
      return;
    }

    final total = int.parse(quantityController.text.trim());

    final equipment = Equipment(
      name: nameController.text.trim(),
      category: categoryController.text.trim(),
      totalQuantity: total,
      availableQuantity: total - borrowedQuantity - damagedQuantity,
      damagedQuantity: damagedQuantity,
      location: locationController.text.trim(),
      description: descriptionController.text.trim(),
    );

    Navigator.pop(context, equipment);
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.equipment != null;

    return AlertDialog(
      title: Text(isEditing ? 'Edit Equipment' : 'Add Equipment'),
      content: SizedBox(
        width: 400,
        child: SingleChildScrollView(
          child: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: nameController,
                  decoration: const InputDecoration(
                    labelText: 'Equipment Name',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.science_outlined),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter equipment name';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: categoryController,
                  decoration: const InputDecoration(
                    labelText: 'Category',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.category_outlined),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter category';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: quantityController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Total Quantity',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.numbers),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter quantity';
                    }

                    final quantity = int.tryParse(value.trim());

                    if (quantity == null || quantity <= 0) {
                      return 'Enter a positive whole number';
                    }

                    if (quantity < borrowedQuantity + damagedQuantity) {
                      return 'Quantity must be at least ${borrowedQuantity + damagedQuantity}';
                    }

                    return null;
                  },
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: locationController,
                  decoration: const InputDecoration(
                    labelText: 'Location',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.location_on_outlined),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter location';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: descriptionController,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    labelText: 'Description (Optional)',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.description_outlined),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: saveEquipment,
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF0D1B2A),
            foregroundColor: Colors.white,
          ),
          child: Text(isEditing ? 'Update' : 'Save'),
        ),
      ],
    );
  }
}
