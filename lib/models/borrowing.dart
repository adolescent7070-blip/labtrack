
class Borrowing {
  final String studentName;
  final String registrationNumber;
  final String equipmentName;
  final int quantityBorrowed;
  final DateTime borrowingDate;
  final DateTime expectedReturnDate;

  int returnedGood;
  int returnedDamaged;

  Borrowing({
    required this.studentName,
    required this.registrationNumber,
    required this.equipmentName,
    required this.quantityBorrowed,
    required this.borrowingDate,
    required this.expectedReturnDate,
    this.returnedGood = 0,
    this.returnedDamaged = 0,
  });

  int get outstandingQuantity {
    return quantityBorrowed - returnedGood - returnedDamaged;
  }

  bool get isReturned {
    return outstandingQuantity == 0;
  }
}
