import 'package:flutter/material.dart';

class RoomListPage extends StatefulWidget {
  const RoomListPage({super.key});

  @override
  State<RoomListPage> createState() => _RoomListPageState();
}

class _RoomListPageState extends State<RoomListPage> {
  double _priceLimit = 500;
  String _selectedRoomType = 'All';
  
  bool _wifi = true;
  bool _breakfast = false;
  bool _pool = false;

  final List<Map<String, dynamic>> _rooms = [
    {
      'name': 'Executive King Room',
      'price': 450,
      'type': 'Suite',
      'img': 'https://images.unsplash.com/photo-1618773928121-c32242e63f39?auto=format&fit=crop&w=400&q=80',
      'details': 'Equipped with a plush king-size bed, private work office space, minibar, and premium luxury bathroom facilities.'
    },
    {
      'name': 'Superior Double Room',
      'price': 280,
      'type': 'Double',
      'img': 'https://images.unsplash.com/photo-1590490360182-c33d57733427?auto=format&fit=crop&w=400&q=80',
      'details': 'Includes two spacious queen-size beds, complete city skyline balcony view, and tea/coffee facilities.'
    },
    {
      'name': 'Premium Single Room',
      'price': 180,
      'type': 'Single',
      'img': 'https://images.unsplash.com/photo-1505691938895-1758d7feb511?auto=format&fit=crop&w=400&q=80',
      'details': 'Ideal for business travelers. High-speed Wi-Fi, desk office, single comfortable cozy bed, and smart TV.'
    }
  ];

  void _showReceiptSummary(BuildContext context, Map<String, dynamic> dynamicSpecs, Map<String, dynamic> room) {
    int totalCost = room['price'];
    if (dynamicSpecs['breakfast'] == true) totalCost += 50;
    if (dynamicSpecs['airport'] == true) totalCost += 100;
    if (dynamicSpecs['spa'] == true) totalCost += 80;

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: const Color(0xFFFFFDE7),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: const Row(
            children: [
              Icon(Icons.check_circle_rounded, color: Color(0xFF800020), size: 28),
              SizedBox(width: 8),
              Text('Booking Confirmed', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20, color: Color(0xFF800020))),
            ],
          ),
          content: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('Hi there! Here is your custom luxury booking receipt:', style: TextStyle(color: Color(0xFF5D4037))),
                const Divider(height: 24, thickness: 1, color: Color(0xFF800020)),
                
                _buildReceiptRow('Guest Name', dynamicSpecs['guestName']),
                _buildReceiptRow('Room Selected', room['name']),
                _buildReceiptRow('Room View', dynamicSpecs['view']),
                // FIX: Used outer double quotes to avoid premature string ending
                _buildReceiptRow('Stay Period', "${dynamicSpecs['checkIn']} - ${dynamicSpecs['checkOut']}"),
                _buildReceiptRow('Accommodations', dynamicSpecs['guests']),
                
                const SizedBox(height: 12),
                const Text('Amenities Chosen:', style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF800020))),
                const SizedBox(height: 4),
                
                Wrap(
                  spacing: 4,
                  children: [
                    if (_wifi) const Chip(backgroundColor: Color(0xFFFFF9C4), label: Text('Wi-Fi')),
                    if (dynamicSpecs['breakfast'] == true) const Chip(backgroundColor: Color(0xFFFFF9C4), label: Text('Breakfast (RM50)')),
                    if (dynamicSpecs['airport'] == true) const Chip(backgroundColor: Color(0xFFFFF9C4), label: Text('Airport Ride (RM100)')),
                    if (dynamicSpecs['spa'] == true) const Chip(backgroundColor: Color(0xFFFFF9C4), label: Text('Spa Access (RM80)')),
                  ],
                ),
                const Divider(height: 24, thickness: 1, color: Color(0xFF800020)),
                
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Total Charges', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF5D4037))),
                    Text('RM $totalCost', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF800020))),
                  ],
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Modify Booking', style: TextStyle(color: Color(0xFF5D4037))),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    backgroundColor: Color(0xFF800020),
                    content: Text('Payment confirmed! Enjoy your stay.', style: TextStyle(color: Color(0xFFFFFDE7))),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF800020)),
              child: const Text('Confirm Payment', style: TextStyle(color: Color(0xFFFFFDE7))),
            ),
          ],
        );
      },
    );
  }

  Widget _buildReceiptRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Color(0xFF5D4037))),
          Flexible(child: Text(value, style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF800020)), textAlign: TextAlign.right)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final Map<String, dynamic> dynamicSpecs = (ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?) ?? {
      'guestName': 'Guest',
      'checkIn': 'Not Selected',
      'checkOut': 'Not Selected',
      'guests': '2 Adults',
      'breakfast': false,
      'airport': false,
      'spa': false,
      'view': 'City View',
    };

    return Scaffold(
      appBar: AppBar(
        title: const Text('Available Rooms', style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFFFFFDE7))),
        backgroundColor: const Color(0xFF800020),
        iconTheme: const IconThemeData(color: Color(0xFFFFFDE7)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          Card(
            margin: const EdgeInsets.all(12),
            elevation: 2,
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: ExpansionTile(
                title: const Text('Filter Room Preferences', style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF800020))),
                leading: const Icon(Icons.filter_list_rounded, color: Color(0xFF800020)),
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Max Price per Night:', style: TextStyle(fontWeight: FontWeight.w600)),
                      Text('RM ${_priceLimit.round()}', style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF800020))),
                    ],
                  ),
                  Slider(
                    value: _priceLimit,
                    min: 150,
                    max: 600,
                    divisions: 9,
                    activeColor: const Color(0xFF800020),
                    onChanged: (val) => setState(() => _priceLimit = val),
                  ),

                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text('Room Class Type:', style: TextStyle(fontWeight: FontWeight.w600)),
                  ),
                  Row(
                    children: [
                      Radio<String>(
                        value: 'All',
                        groupValue: _selectedRoomType,
                        activeColor: const Color(0xFF800020),
                        onChanged: (val) => setState(() => _selectedRoomType = val!),
                      ),
                      const Text('All'),
                      Radio<String>(
                        value: 'Single',
                        groupValue: _selectedRoomType,
                        activeColor: const Color(0xFF800020),
                        onChanged: (val) => setState(() => _selectedRoomType = val!),
                      ),
                      const Text('Single'),
                      Radio<String>(
                        value: 'Suite',
                        groupValue: _selectedRoomType,
                        activeColor: const Color(0xFF800020),
                        onChanged: (val) => setState(() => _selectedRoomType = val!),
                      ),
                      const Text('Suite'),
                    ],
                  ),

                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text('Essential Facilities:', style: TextStyle(fontWeight: FontWeight.w600)),
                  ),
                  Row(
                    children: [
                      Checkbox(value: _wifi, activeColor: const Color(0xFF800020), onChanged: (val) => setState(() => _wifi = val ?? false)),
                      const Text('Wi-Fi'),
                      Checkbox(value: _breakfast, activeColor: const Color(0xFF800020), onChanged: (val) => setState(() => _breakfast = val ?? false)),
                      const Text('Breakfast'),
                      Checkbox(value: _pool, activeColor: const Color(0xFF800020), onChanged: (val) => setState(() => _pool = val ?? false)),
                      const Text('Pool'),
                    ],
                  ),
                ],
              ),
            ),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: _rooms.length,
              itemBuilder: (context, index) {
                final room = _rooms[index];
                
                if (room['price'] > _priceLimit) return const SizedBox.shrink();
                if (_selectedRoomType != 'All' && room['type'] != _selectedRoomType) return const SizedBox.shrink();

                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  child: Column(
                    children: [
                      Image.network(room['img'], height: 160, width: double.infinity, fit: BoxFit.cover),
                      ListTile(
                        title: Text(room['name'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Color(0xFF800020))),
                        subtitle: Text('Type: ${room['type']} • View: ${dynamicSpecs['view']}'),
                        trailing: Text('RM ${room['price']}/night', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF800020))),
                      ),

                      ExpansionTile(
                        title: const Text('Read Facilities & Info', style: TextStyle(fontSize: 14, color: Colors.grey)),
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(room['details'], style: const TextStyle(color: Colors.black87)),
                                const SizedBox(height: 12),
                                Wrap(
                                  spacing: 8,
                                  children: [
                                    Chip(
                                      backgroundColor: const Color(0xFFFFF9C4),
                                      avatar: const Icon(Icons.wifi, size: 16, color: Color(0xFF800020)),
                                      label: const Text('Free Wi-Fi'),
                                    ),
                                    Chip(
                                      backgroundColor: const Color(0xFFFFF9C4),
                                      avatar: const Icon(Icons.pool_rounded, size: 16, color: Color(0xFF800020)),
                                      label: const Text('Swimming Pool Access'),
                                    ),
                                    Chip(
                                      backgroundColor: const Color(0xFFFFF9C4),
                                      avatar: const Icon(Icons.flatware_rounded, size: 16, color: Color(0xFF800020)),
                                      label: const Text('Premium Service'),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 12),
                                ElevatedButton(
                                  onPressed: () => _showReceiptSummary(context, dynamicSpecs, room),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xFF800020),
                                    foregroundColor: const Color(0xFFFFFDE7),
                                    minimumSize: const Size(double.infinity, 40),
                                  ),
                                  child: const Text('Instant Book'),
                                )
                              ],
                            ),
                          )
                        ],
                      )
                    ],
                  ),
                );
              },
            ),
          )
        ],
      ),
    );
  }
}
