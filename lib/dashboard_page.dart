import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  DateTime? _checkInDate;
  DateTime? _checkOutDate;
  double _adultsCount = 2;
  double _childrenCount = 0;

  bool _includeBreakfast = false;
  bool _includeAirportPickup = false;
  bool _includeSpa = false;

  String _preferredView = 'City View';

  Future<void> _selectDate(BuildContext context, bool isCheckIn) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (picked != null) {
      setState(() {
        if (isCheckIn) {
          _checkInDate = picked;
        } else {
          _checkOutDate = picked;
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final Map<String, dynamic> args = (ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?) ?? {'name': 'Guest'};
    final String guestName = args['name'];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard', style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFFFFFDE7))),
        backgroundColor: const Color(0xFF800020),
        iconTheme: const IconThemeData(color: Color(0xFFFFFDE7)),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => Navigator.pushReplacementNamed(context, '/login'),
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Stack(
              children: [
                Container(
                  height: 180,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: NetworkImage('https://images.unsplash.com/photo-1571896349842-33c89424de2d?auto=format&fit=crop&w=800&q=80'),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Container(
                  height: 180,
                  color: Colors.black.withValues(alpha: 0.45),
                  alignment: Alignment.centerLeft,
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Welcome, $guestName!', style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 4),
                      const Text('Let\'s customize your luxury retreat stay.', style: TextStyle(color: Colors.white70, fontSize: 14)),
                    ],
                  ),
                )
              ],
            ),

            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Customize Reservation Details', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF800020))),
                  const SizedBox(height: 16),

                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () => _selectDate(context, true),
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: Color(0xFF800020)),
                            foregroundColor: const Color(0xFF800020),
                          ),
                          icon: const Icon(Icons.calendar_today_rounded),
                          label: Text(_checkInDate == null ? 'Check-in Date' : DateFormat('dd/MM/yyyy').format(_checkInDate!)),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () => _selectDate(context, false),
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: Color(0xFF800020)),
                            foregroundColor: const Color(0xFF800020),
                          ),
                          icon: const Icon(Icons.calendar_today_rounded),
                          label: Text(_checkOutDate == null ? 'Check-out Date' : DateFormat('dd/MM/yyyy').format(_checkOutDate!)),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  Text('Adults: ${_adultsCount.toInt()}', style: const TextStyle(fontWeight: FontWeight.w600, color: Color(0xFF5D4037))),
                  Slider(
                    value: _adultsCount,
                    min: 1,
                    max: 5,
                    divisions: 4,
                    activeColor: const Color(0xFF800020),
                    inactiveColor: const Color(0xFFFFF9C4),
                    label: _adultsCount.toInt().toString(),
                    onChanged: (value) => setState(() => _adultsCount = value),
                  ),

                  Text('Children: ${_childrenCount.toInt()}', style: const TextStyle(fontWeight: FontWeight.w600, color: Color(0xFF5D4037))),
                  Slider(
                    value: _childrenCount,
                    min: 0,
                    max: 4,
                    divisions: 4,
                    activeColor: const Color(0xFF800020),
                    inactiveColor: const Color(0xFFFFF9C4),
                    label: _childrenCount.toInt().toString(),
                    onChanged: (value) => setState(() => _childrenCount = value),
                  ),
                  const SizedBox(height: 16),

                  const Text('Extra Amenities', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF800020))),
                  CheckboxListTile(
                    title: const Text('Complimentary Breakfast'),
                    value: _includeBreakfast,
                    activeColor: const Color(0xFF800020),
                    onChanged: (val) => setState(() => _includeBreakfast = val ?? false),
                    controlAffinity: ListTileControlAffinity.leading,
                  ),
                  CheckboxListTile(
                    title: const Text('Airport Pickup Service'),
                    value: _includeAirportPickup,
                    activeColor: const Color(0xFF800020),
                    onChanged: (val) => setState(() => _includeAirportPickup = val ?? false),
                    controlAffinity: ListTileControlAffinity.leading,
                  ),
                  CheckboxListTile(
                    title: const Text('Exclusive Spa & Wellness Access'),
                    value: _includeSpa,
                    activeColor: const Color(0xFF800020),
                    onChanged: (val) => setState(() => _includeSpa = val ?? false),
                    controlAffinity: ListTileControlAffinity.leading,
                  ),
                  const SizedBox(height: 16),

                  const Text('Preferred Room View', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF800020))),
                  RadioListTile<String>(
                    title: const Text('City Skyline View'),
                    value: 'City View',
                    groupValue: _preferredView,
                    activeColor: const Color(0xFF800020),
                    onChanged: (val) => setState(() => _preferredView = val!),
                  ),
                  RadioListTile<String>(
                    title: const Text('Scenic Sea View'),
                    value: 'Sea View',
                    groupValue: _preferredView,
                    activeColor: const Color(0xFF800020),
                    onChanged: (val) => setState(() => _preferredView = val!),
                  ),
                  const SizedBox(height: 24),

                  ElevatedButton(
                    onPressed: () {
                      Navigator.pushNamed(
                        context, 
                        '/room_list',
                        arguments: {
                          'guestName': guestName,
                          'checkIn': _checkInDate != null ? DateFormat('dd MMM yyyy').format(_checkInDate!) : 'Not Selected',
                          'checkOut': _checkOutDate != null ? DateFormat('dd MMM yyyy').format(_checkOutDate!) : 'Not Selected',
                          'guests': '${_adultsCount.toInt()} Adults, ${_childrenCount.toInt()} Children',
                          'breakfast': _includeBreakfast,
                          'airport': _includeAirportPickup,
                          'spa': _includeSpa,
                          'view': _preferredView,
                        },
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF800020),
                      foregroundColor: const Color(0xFFFFFDE7),
                      minimumSize: const Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: const Text('Explore Available Rooms', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
