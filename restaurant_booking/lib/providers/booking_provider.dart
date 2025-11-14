import 'package:flutter/foundation.dart';
import '../models/booking_data.dart';

class BookingProvider extends ChangeNotifier {
  final BookingData _bookingData = BookingData();
  final List<Review> _reviews = [
    Review(
      userName: 'Sarah Johnson',
      rating: 5.0,
      comment: 'Amazing food and great service! The Deluxe Package was perfect for our family gathering.',
      date: DateTime.now().subtract(const Duration(days: 5)),
    ),
    Review(
      userName: 'Michael Chen',
      rating: 4.5,
      comment: 'Excellent experience. The decoration for the birthday celebration was beautiful.',
      date: DateTime.now().subtract(const Duration(days: 12)),
    ),
    Review(
      userName: 'Emily Davis',
      rating: 5.0,
      comment: 'Premium Package exceeded our expectations. Highly recommend!',
      date: DateTime.now().subtract(const Duration(days: 20)),
    ),
  ];
  
  BookingData get bookingData => _bookingData;
  List<Review> get reviews => _reviews;
  
  void updateName(String value) {
    _bookingData.name = value;
    notifyListeners();
  }
  
  void updateAddress(String value) {
    _bookingData.address = value;
    notifyListeners();
  }
  
  void updatePhoneNumber(String value) {
    _bookingData.phoneNumber = value;
    notifyListeners();
  }
  
  void updateEmail(String value) {
    _bookingData.email = value;
    notifyListeners();
  }
  
  void updateReservationDate(DateTime value) {
    _bookingData.reservationDate = value;
    notifyListeners();
  }
  
  void updateReservationTime(TimeOfDay value) {
    _bookingData.reservationTime = value;
    notifyListeners();
  }
  
  void updateDineInStartTime(TimeOfDay value) {
    _bookingData.dineInStartTime = value;
    notifyListeners();
  }
  
  void updateDineInEndTime(TimeOfDay value) {
    _bookingData.dineInEndTime = value;
    notifyListeners();
  }
  
  void updateDineInHours(int value) {
    _bookingData.dineInHours = value;
    notifyListeners();
  }
  
  void updateBirthdayCelebration(bool value) {
    _bookingData.birthdayCelebration = value;
    notifyListeners();
  }
  
  void updateDecoration(bool value) {
    _bookingData.decoration = value;
    notifyListeners();
  }
  
  void updateNumberOfGuests(int value) {
    _bookingData.numberOfGuests = value;
    notifyListeners();
  }
  
  void updateSelectedMenuPackage(String value) {
    _bookingData.selectedMenuPackage = value;
    notifyListeners();
  }
  
  void toggleAdditionalMenuItem(String item) {
    if (_bookingData.additionalMenuItems.contains(item)) {
      _bookingData.additionalMenuItems.remove(item);
    } else {
      _bookingData.additionalMenuItems.add(item);
    }
    notifyListeners();
  }
  
  void applyDiscountCode(String code) {
    _bookingData.applyDiscountCode(code);
    notifyListeners();
  }
  
  void addReview(Review review) {
    _reviews.insert(0, review);
    notifyListeners();
  }
}
