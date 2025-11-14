class BookingData {
  String name = '';
  String address = '';
  String phoneNumber = '';
  String email = '';
  DateTime? reservationDate;
  TimeOfDay? reservationTime;
  TimeOfDay? dineInStartTime;
  TimeOfDay? dineInEndTime;
  int dineInHours = 3;
  bool birthdayCelebration = false;
  bool decoration = false;
  int numberOfGuests = 1;
  
  String? selectedMenuPackage;
  List<String> additionalMenuItems = [];
  
  String discountCode = '';
  double discountPercentage = 0.0;
  
  double get basePackagePrice {
    switch (selectedMenuPackage) {
      case 'Deluxe Package':
        return 500.0;
      case 'Premium Package':
        return 800.0;
      case 'Luxury Package':
        return 1200.0;
      default:
        return 0.0;
    }
  }
  
  double get dineInRatePrice {
    switch (dineInHours) {
      case 3:
        return 50.0;
      case 4:
        return 75.0;
      case 5:
        return 100.0;
      default:
        return 50.0;
    }
  }
  
  double get additionalRequestsPrice {
    double price = 0.0;
    if (birthdayCelebration) price += 100.0;
    if (decoration) price += 150.0;
    return price;
  }
  
  double get additionalMenuPrice {
    return additionalMenuItems.length * 50.0;
  }
  
  double get subtotal {
    return basePackagePrice + dineInRatePrice + additionalRequestsPrice + additionalMenuPrice;
  }
  
  double get discountAmount {
    return subtotal * (discountPercentage / 100);
  }
  
  double get totalPrice {
    return subtotal - discountAmount;
  }
  
  void applyDiscountCode(String code) {
    discountCode = code.toUpperCase();
    switch (discountCode) {
      case 'WELCOME10':
        discountPercentage = 10.0;
        break;
      case 'SAVE20':
        discountPercentage = 20.0;
        break;
      case 'VIP30':
        discountPercentage = 30.0;
        break;
      default:
        discountPercentage = 0.0;
    }
  }
}

class TimeOfDay {
  final int hour;
  final int minute;
  
  TimeOfDay({required this.hour, required this.minute});
  
  @override
  String toString() {
    final h = hour.toString().padLeft(2, '0');
    final m = minute.toString().padLeft(2, '0');
    return '$h:$m';
  }
}

class MenuPackage {
  final String name;
  final String description;
  final double price;
  final List<String> includedItems;
  final String imageUrl;
  
  MenuPackage({
    required this.name,
    required this.description,
    required this.price,
    required this.includedItems,
    required this.imageUrl,
  });
}

class Review {
  final String userName;
  final double rating;
  final String comment;
  final DateTime date;
  
  Review({
    required this.userName,
    required this.rating,
    required this.comment,
    required this.date,
  });
}
