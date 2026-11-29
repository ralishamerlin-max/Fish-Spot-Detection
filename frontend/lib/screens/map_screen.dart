import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class FishSpot {
  final String id;
  final String name;
  final LatLng location;
  final String confidence; // 'High' or 'Medium'
  final String depth;
  final String speciesHint;

  const FishSpot({
    required this.id,
    required this.name,
    required this.location,
    required this.confidence,
    required this.depth,
    required this.speciesHint,
  });
}

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  final MapController _mapController = MapController();
  static const LatLng _negomboCenter = LatLng(7.2083, 79.8358);

  bool _onlyHighConfidence = false;
  FishSpot? _selectedSpot;

  final List<FishSpot> _spots = const [
    FishSpot(
      id: '1',
      name: 'Negombo West Reef',
      location: LatLng(7.2120, 79.8120),
      confidence: 'High',
      depth: '28m',
      speciesHint: 'Tuna & Trevally',
    ),
    FishSpot(
      id: '2',
      name: 'Lagoon Channel Edge',
      location: LatLng(7.1960, 79.8260),
      confidence: 'Medium',
      depth: '14m',
      speciesHint: 'Mullet & Snapper',
    ),
    FishSpot(
      id: '3',
      name: 'North Offshore Shelf',
      location: LatLng(7.2350, 79.8050),
      confidence: 'High',
      depth: '42m',
      speciesHint: 'Sailfish & Mackerel',
    ),
  ];

  List<FishSpot> get _visibleSpots {
    if (!_onlyHighConfidence) return _spots;
    return _spots.where((s) => s.confidence == 'High').toList();
  }

  void _recenterMap() {
    _mapController.move(_negomboCenter, 12.5);
  }

  @override
  Widget build(BuildContext context) {
    final spots = _visibleSpots;

    return Stack(
      children: [
        FlutterMap(
          mapController: _mapController,
          options: const MapOptions(
            initialCenter: _negomboCenter,
            initialZoom: 12.5,
          ),
          children: [
            TileLayer(
              urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
              userAgentPackageName: 'com.example.fish_spot_app',
            ),
            MarkerLayer(
              markers: spots.map((spot) {
                final isSelected = _selectedSpot?.id == spot.id;
                final isHigh = spot.confidence == 'High';

                return Marker(
                  point: spot.location,
                  width: isSelected ? 54 : 44,
                  height: isSelected ? 54 : 44,
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedSpot = spot;
                      });
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: isHigh ? Colors.teal.shade700 : Colors.amber.shade800,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Colors.white,
                          width: isSelected ? 3.5 : 2,
                        ),
                        boxShadow: const [
                          BoxShadow(
                            color: Colors.black26,
                            blurRadius: 6,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.set_meal,
                        color: Colors.white,
                        size: 22,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        ),

        // Top Filter & Recenter Controls
        Positioned(
          top: 12,
          left: 12,
          right: 12,
          child: Row(
            children: [
              FilterChip(
                label: const Text('High Confidence Only'),
                selected: _onlyHighConfidence,
                onSelected: (selected) {
                  setState(() {
                    _onlyHighConfidence = selected;
                    if (_selectedSpot != null &&
                        selected &&
                        _selectedSpot!.confidence != 'High') {
                      _selectedSpot = null;
                    }
                  });
                },
              ),
              const Spacer(),
              FloatingActionButton.small(
                heroTag: 'recenter_btn',
                onPressed: _recenterMap,
                tooltip: 'Center on Negombo',
                child: const Icon(Icons.my_location),
              ),
            ],
          ),
        ),

        // Selected Spot Detail Card
        if (_selectedSpot != null)
          Positioned(
            left: 12,
            right: 12,
            bottom: 12,
            child: Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            _selectedSpot!.name,
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.close),
                          onPressed: () {
                            setState(() {
                              _selectedSpot = null;
                            });
                          },
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text('Confidence: ${_selectedSpot!.confidence}'),
                    Text('Depth: ${_selectedSpot!.depth}  •  Likely Catch: ${_selectedSpot!.speciesHint}'),
                    Text(
                      'Coords: ${_selectedSpot!.location.latitude.toStringAsFixed(4)}, '
                      '${_selectedSpot!.location.longitude.toStringAsFixed(4)}',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}