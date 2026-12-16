import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String selectedArea = 'Negombo';

  final List<String> locations = [
    'Negombo',
    'Colombo',
    'Galle',
  ];

  void showNotification() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('New fishing conditions are available!'),
        backgroundColor: Color(0xFF007F89),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Hello, Fisherman! 👋',
            style: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
              color: Color(0xFF164653),
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Find the best fishing areas today.',
            style: TextStyle(
              color: Colors.blueGrey,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 22),

          const Text(
            'Select Fishing Area',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),

          DropdownButtonFormField<String>(
            initialValue: selectedArea,
            decoration: InputDecoration(
              prefixIcon: const Icon(
                Icons.location_on,
                color: Color(0xFF007F89),
              ),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide.none,
              ),
            ),
            items: locations.map((location) {
              return DropdownMenuItem(
                value: location,
                child: Text(location),
              );
            }).toList(),
            onChanged: (value) {
              if (value != null) {
                setState(() {
                  selectedArea = value;
                });
              }
            },
          ),

          const SizedBox(height: 22),

          const Text(
            'Interactive Fishing Map',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),

          Container(
            height: 220,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              gradient: const LinearGradient(
                colors: [
                  Color(0xFFB5E4E8),
                  Color(0xFF4BA6B5),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Stack(
              children: [
                const Positioned(
                  top: 15,
                  left: 15,
                  child: Chip(
                    avatar: Icon(
                      Icons.map,
                      color: Colors.white,
                      size: 18,
                    ),
                    label: Text(
                      'Fishing Locations',
                      style: TextStyle(color: Colors.white),
                    ),
                    backgroundColor: Color(0xFF007F89),
                  ),
                ),
                Positioned(
                  top: 85,
                  left: 65,
                  child: locationPin('Negombo'),
                ),
                Positioned(
                  top: 135,
                  left: 180,
                  child: locationPin('Colombo'),
                ),
                Positioned(
                  top: 95,
                  right: 45,
                  child: locationPin('Galle'),
                ),
                const Positioned(
                  bottom: 12,
                  right: 12,
                  child: Icon(
                    Icons.satellite_alt,
                    size: 30,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 22),

          const Text(
            'Fishing Area Prediction',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: const Color(0xFF007F89),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(
                  Icons.phishing,
                  color: Colors.white,
                  size: 32,
                ),
                const SizedBox(height: 12),
                Text(
                  selectedArea,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Demo prediction: Good fishing conditions',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 14),
                const Row(
                  children: [
                    Icon(
                      Icons.check_circle,
                      color: Colors.lightGreenAccent,
                    ),
                    SizedBox(width: 8),
                    Text(
                      'Favorable Area',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 22),

          const Text(
            'Satellite Data Integration',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),

          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Row(
              children: [
                Icon(
                  Icons.satellite_alt,
                  color: Color(0xFF007F89),
                  size: 38,
                ),
                SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Satellite Information',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        'Satellite data connection pending',
                        style: TextStyle(
                          color: Colors.blueGrey,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.info_outline,
                  color: Colors.orange,
                ),
              ],
            ),
          ),

          const SizedBox(height: 22),

          const Text(
            'Sea Conditions',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),

          Row(
            children: [
              conditionCard(Icons.air, 'Wind', 'Demo'),
              const SizedBox(width: 10),
              conditionCard(Icons.water, 'Sea', 'Demo'),
              const SizedBox(width: 10),
              conditionCard(
                Icons.thermostat,
                'Temperature',
                'Demo',
              ),
            ],
          ),

          const SizedBox(height: 25),

          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton.icon(
              onPressed: showNotification,
              icon: const Icon(Icons.notifications_active),
              label: const Text('Enable Notifications'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF164653),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget locationPin(String location) {
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedArea = location;
        });
      },
      child: Column(
        children: [
          const Icon(
            Icons.location_on,
            color: Colors.red,
            size: 36,
          ),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 7,
              vertical: 3,
            ),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              location,
              style: const TextStyle(fontSize: 11),
            ),
          ),
        ],
      ),
    );
  }

  Widget conditionCard(
    IconData icon,
    String title,
    String value,
  ) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(
          vertical: 16,
          horizontal: 5,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              color: const Color(0xFF007F89),
              size: 27,
            ),
            const SizedBox(height: 8),
            Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 11,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              value,
              style: const TextStyle(
                color: Colors.blueGrey,
                fontSize: 11,
              ),
            ),
          ],
        ),
      ),
    );
  }
}