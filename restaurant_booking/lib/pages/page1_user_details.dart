import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../providers/booking_provider.dart';
import '../models/booking_data.dart' as model;

class Page1UserDetails extends StatefulWidget {
  const Page1UserDetails({super.key});

  @override
  State<Page1UserDetails> createState() => _Page1UserDetailsState();
}

class _Page1UserDetailsState extends State<Page1UserDetails> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _addressController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();

  bool _showUserInfo = false;

  @override
  void dispose() {
    _nameController.dispose();
    _addressController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _selectDate(BuildContext context) async {
    final provider = Provider.of<BookingProvider>(context, listen: false);
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: provider.bookingData.reservationDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (picked != null) {
      provider.updateReservationDate(picked);
    }
  }

  Future<void> _selectTime(BuildContext context, String type) async {
    final provider = Provider.of<BookingProvider>(context, listen: false);
    final TimeOfDay initialTime = TimeOfDay.now();
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: initialTime,
    );
    if (picked != null) {
      final customTime = model.TimeOfDay(
        hour: picked.hour,
        minute: picked.minute,
      );
      if (type == 'reservation') {
        provider.updateReservationTime(customTime);
      } else if (type == 'start') {
        provider.updateDineInStartTime(customTime);
      } else if (type == 'end') {
        provider.updateDineInEndTime(customTime);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Selera Impian'),
        backgroundColor: Colors.orange[700],
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.home),
            onPressed: () {
              Navigator.pushNamedAndRemoveUntil(context, '/', (route) => false);
            },
          ),
        ],
      ),
      body: Consumer<BookingProvider>(
        builder: (context, provider, child) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'User Details',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Colors.orange[700],
                    ),
                  ),
                  const SizedBox(height: 20),

                  TextFormField(
                    controller: _nameController,
                    decoration: const InputDecoration(
                      labelText: 'Name',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.person),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your name';
                      }
                      if (value.length < 2) {
                        return 'Name must be at least 2 characters';
                      }
                      return null;
                    },
                    onChanged: provider.updateName,
                  ),
                  const SizedBox(height: 16),

                  TextFormField(
                    controller: _addressController,
                    decoration: const InputDecoration(
                      labelText: 'Address',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.home),
                    ),
                    maxLines: 2,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your address';
                      }
                      if (value.length < 10) {
                        return 'Please enter a complete address';
                      }
                      return null;
                    },
                    onChanged: provider.updateAddress,
                  ),
                  const SizedBox(height: 16),

                  TextFormField(
                    controller: _phoneController,
                    decoration: const InputDecoration(
                      labelText: 'Phone Number',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.phone),
                    ),
                    keyboardType: TextInputType.phone,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your phone number';
                      }
                      if (!RegExp(r'^\+?[\d\s-]{10,}$').hasMatch(value)) {
                        return 'Please enter a valid phone number';
                      }
                      return null;
                    },
                    onChanged: provider.updatePhoneNumber,
                  ),
                  const SizedBox(height: 16),

                  TextFormField(
                    controller: _emailController,
                    decoration: const InputDecoration(
                      labelText: 'Email',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.email),
                    ),
                    keyboardType: TextInputType.emailAddress,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your email';
                      }
                      if (!RegExp(
                        r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                      ).hasMatch(value)) {
                        return 'Please enter a valid email address';
                      }
                      return null;
                    },
                    onChanged: provider.updateEmail,
                  ),
                  const SizedBox(height: 24),

                  Text(
                    'Reservation Details',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),

                  ListTile(
                    title: const Text('Reservation Date'),
                    subtitle: Text(
                      provider.bookingData.reservationDate != null
                          ? DateFormat(
                              'MMMM dd, yyyy',
                            ).format(provider.bookingData.reservationDate!)
                          : 'Not selected',
                    ),
                    trailing: const Icon(Icons.calendar_today),
                    tileColor: Colors.grey[100],
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    onTap: () => _selectDate(context),
                  ),
                  const SizedBox(height: 12),

                  ListTile(
                    title: const Text('Reservation Time'),
                    subtitle: Text(
                      provider.bookingData.reservationTime?.toString() ??
                          'Not selected',
                    ),
                    trailing: const Icon(Icons.access_time),
                    tileColor: Colors.grey[100],
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    onTap: () => _selectTime(context, 'reservation'),
                  ),
                  const SizedBox(height: 16),

                  ListTile(
                    title: const Text('Dine-in Start Time'),
                    subtitle: Text(
                      provider.bookingData.dineInStartTime?.toString() ??
                          'Not selected',
                    ),
                    trailing: const Icon(Icons.access_time),
                    tileColor: Colors.grey[100],
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    onTap: () => _selectTime(context, 'start'),
                  ),
                  const SizedBox(height: 12),

                  ListTile(
                    title: const Text('Dine-in End Time'),
                    subtitle: Text(
                      provider.bookingData.dineInEndTime?.toString() ??
                          'Not selected',
                    ),
                    trailing: const Icon(Icons.access_time),
                    tileColor: Colors.grey[100],
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    onTap: () => _selectTime(context, 'end'),
                  ),
                  const SizedBox(height: 16),

                  const Text(
                    'Dine-in Duration',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: RadioListTile<int>(
                          title: const Text('3 hours'),
                          value: 3,
                          groupValue: provider.bookingData.dineInHours,
                          onChanged: (value) =>
                              provider.updateDineInHours(value!),
                        ),
                      ),
                      Expanded(
                        child: RadioListTile<int>(
                          title: const Text('4 hours'),
                          value: 4,
                          groupValue: provider.bookingData.dineInHours,
                          onChanged: (value) =>
                              provider.updateDineInHours(value!),
                        ),
                      ),
                      Expanded(
                        child: RadioListTile<int>(
                          title: const Text('5 hours'),
                          value: 5,
                          groupValue: provider.bookingData.dineInHours,
                          onChanged: (value) =>
                              provider.updateDineInHours(value!),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  const Text(
                    'Additional Requests',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                  ),
                  CheckboxListTile(
                    title: const Text('Birthday Celebration (+RM100)'),
                    value: provider.bookingData.birthdayCelebration,
                    onChanged: (value) =>
                        provider.updateBirthdayCelebration(value!),
                  ),
                  CheckboxListTile(
                    title: const Text('Decoration (+RM150)'),
                    value: provider.bookingData.decoration,
                    onChanged: (value) => provider.updateDecoration(value!),
                  ),
                  const SizedBox(height: 16),

                  TextFormField(
                    decoration: const InputDecoration(
                      labelText: 'Number of Guests',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.group),
                    ),
                    keyboardType: TextInputType.number,
                    initialValue: provider.bookingData.numberOfGuests
                        .toString(),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter number of guests';
                      }
                      final number = int.tryParse(value);
                      if (number == null || number < 1) {
                        return 'Please enter a valid number (minimum 1)';
                      }
                      if (number > 100) {
                        return 'Maximum 100 guests allowed';
                      }
                      return null;
                    },
                    onChanged: (value) {
                      final number = int.tryParse(value);
                      if (number != null && number > 0) {
                        provider.updateNumberOfGuests(number);
                      }
                    },
                  ),
                  const SizedBox(height: 24),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        if (_formKey.currentState!.validate() &&
                            provider.bookingData.reservationDate != null &&
                            provider.bookingData.reservationTime != null) {
                          setState(() {
                            _showUserInfo = true;
                          });
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Validation successful!'),
                            ),
                          );
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Please fill all required fields'),
                              backgroundColor: Colors.red,
                            ),
                          );
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange[700],
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: const Text(
                        'Validate & Show Information',
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                  ),

                  if (_showUserInfo) ...[
                    const SizedBox(height: 24),
                    Card(
                      elevation: 4,
                      color: Colors.orange[50],
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'User Information Summary',
                              style: Theme.of(context).textTheme.titleLarge
                                  ?.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.orange[700],
                                  ),
                            ),
                            const Divider(),
                            _buildInfoRow('Name:', provider.bookingData.name),
                            _buildInfoRow(
                              'Address:',
                              provider.bookingData.address,
                            ),
                            _buildInfoRow(
                              'Phone:',
                              provider.bookingData.phoneNumber,
                            ),
                            _buildInfoRow('Email:', provider.bookingData.email),
                            _buildInfoRow(
                              'Reservation Date:',
                              provider.bookingData.reservationDate != null
                                  ? DateFormat('MMMM dd, yyyy').format(
                                      provider.bookingData.reservationDate!,
                                    )
                                  : 'N/A',
                            ),
                            _buildInfoRow(
                              'Reservation Time:',
                              provider.bookingData.reservationTime
                                      ?.toString() ??
                                  'N/A',
                            ),
                            _buildInfoRow(
                              'Dine-in Start:',
                              provider.bookingData.dineInStartTime
                                      ?.toString() ??
                                  'N/A',
                            ),
                            _buildInfoRow(
                              'Dine-in End:',
                              provider.bookingData.dineInEndTime?.toString() ??
                                  'N/A',
                            ),
                            _buildInfoRow(
                              'Duration:',
                              '${provider.bookingData.dineInHours} hours',
                            ),
                            _buildInfoRow(
                              'Guests:',
                              '${provider.bookingData.numberOfGuests}',
                            ),
                            _buildInfoRow(
                              'Birthday Celebration:',
                              provider.bookingData.birthdayCelebration
                                  ? 'Yes'
                                  : 'No',
                            ),
                            _buildInfoRow(
                              'Decoration:',
                              provider.bookingData.decoration ? 'Yes' : 'No',
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],

                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        if (_formKey.currentState!.validate() &&
                            provider.bookingData.reservationDate != null &&
                            provider.bookingData.reservationTime != null) {
                          Navigator.pushNamed(context, '/menu');
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                'Please complete all required fields first',
                              ),
                              backgroundColor: Colors.red,
                            ),
                          );
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: const Text(
                        'Next: Select Menu Package',
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 150,
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}
