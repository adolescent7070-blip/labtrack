
import 'equipment.dart';
import 'borrowing.dart';

class AppData {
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

  static final List<Borrowing> borrowingList = [];
}
