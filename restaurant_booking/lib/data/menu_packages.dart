import '../models/booking_data.dart';

final List<MenuPackage> menuPackages = [
  MenuPackage(
    name: 'Deluxe Package',
    description: 'Perfect for small gatherings',
    price: 500.0,
    includedItems: [
      'Appetizer Platter',
      'Main Course (Choice of 3)',
      'Side Dishes (2 types)',
      'Dessert',
      'Soft Drinks',
      'Table Setup',
    ],
    imageUrl: 'https://images.unsplash.com/photo-1555939594-58d7cb561ad1?w=800&h=600&fit=crop',
  ),
  MenuPackage(
    name: 'Premium Package',
    description: 'Ideal for special occasions',
    price: 800.0,
    includedItems: [
      'Premium Appetizer Platter',
      'Main Course (Choice of 5)',
      'Side Dishes (4 types)',
      'Soup of the Day',
      'Dessert Selection',
      'Beverages (Soft Drinks & Juice)',
      'Elegant Table Setup',
      'Fresh Flowers',
    ],
    imageUrl: 'https://images.unsplash.com/photo-1414235077428-338989a2e8c0?w=800&h=600&fit=crop',
  ),
  MenuPackage(
    name: 'Luxury Package',
    description: 'Ultimate dining experience',
    price: 1200.0,
    includedItems: [
      'Gourmet Appetizer Selection',
      'Main Course (Choice of 8)',
      'Premium Side Dishes (6 types)',
      'Soup & Salad Bar',
      'Chef\'s Special Desserts',
      'Full Beverage Bar',
      'Premium Table Setup',
      'Floral Arrangements',
      'Live Music (2 hours)',
      'Personalized Menu Cards',
    ],
    imageUrl: 'https://images.unsplash.com/photo-1504674900247-0877df9cc836?w=800&h=600&fit=crop',
  ),
];

final List<String> additionalMenuOptions = [
  'Extra Dessert Platter',
  'Wine Selection',
  'Premium Seafood Add-on',
  'Vegetarian Special',
  'Kids Menu',
  'Cheese Board',
];
