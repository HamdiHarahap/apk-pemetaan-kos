import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_map_location_marker/flutter_map_location_marker.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';

import '../models/residence_model.dart';
import '../services/location_service.dart';
import '../services/route_service.dart';

class MapWidget extends StatefulWidget {
  final List<ResidenceModel> residences;

  final LatLng? userLocation;

  const MapWidget({super.key, required this.residences, this.userLocation});

  @override
  State<MapWidget> createState() => _MapWidgetState();
}

class _MapWidgetState extends State<MapWidget> {
  final MapController mapController = MapController();

  Position? currentPosition;

  List<LatLng> routePoints = [];

  bool isLoadingRoute = false;

  @override
  void initState() {
    super.initState();
    getCurrentLocation();
  }

  // =========================
  // GET CURRENT LOCATION
  // =========================
  Future<void> getCurrentLocation() async {
    final position = await LocationService.getCurrentLocation();

    setState(() {
      currentPosition = position;
    });
  }

  // =========================
  // MOVE TO MY LOCATION
  // =========================
  Future<void> moveToMyLocation() async {
    if (currentPosition == null) return;

    mapController.move(
      LatLng(currentPosition!.latitude, currentPosition!.longitude),
      16,
    );
  }

  // =========================
  // CREATE ROUTE
  // =========================
  Future<void> createRoute(ResidenceModel residence) async {
    if (currentPosition == null) return;

    setState(() {
      isLoadingRoute = true;
    });

    try {
      final route = await RouteService.getRoute(
        startLat: currentPosition!.latitude,
        startLng: currentPosition!.longitude,
        endLat: residence.latitude,
        endLng: residence.longitude,
      );

      setState(() {
        routePoints = route
            .map((e) => LatLng(e.latitude, e.longitude))
            .toList();

        isLoadingRoute = false;
      });

      mapController.move(LatLng(residence.latitude, residence.longitude), 14);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: const Color(0xFF6F4E37),
            content: Text('Rute menuju ${residence.name}'),
          ),
        );
      }
    } catch (e) {
      setState(() {
        isLoadingRoute = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.red,
          content: Text('Gagal membuat rute'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    // DEFAULT CENTER
    LatLng center = const LatLng(3.5615, 98.6560);

    // AMBIL CENTER DARI DATA PERTAMA
    if (widget.residences.isNotEmpty) {
      center = LatLng(
        widget.residences.first.latitude,
        widget.residences.first.longitude,
      );
    }

    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(24),

          child: FlutterMap(
            mapController: mapController,

            options: MapOptions(initialCenter: center, initialZoom: 14),

            children: [
              // =========================
              // TILE
              // =========================
              TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',

                userAgentPackageName: 'com.example.kosmap',
              ),

              // =========================
              // ROUTE LINE
              // =========================
              if (routePoints.isNotEmpty)
                PolylineLayer(
                  polylines: [
                    Polyline(
                      points: routePoints,
                      strokeWidth: 5,
                      color: Colors.blue,
                    ),
                  ],
                ),

              // =========================
              // CURRENT LOCATION LAYER
              // =========================
              CurrentLocationLayer(),

              // =========================
              // MARKERS
              // =========================
              MarkerLayer(
                markers: [
                  // =========================
                  // USER LOCATION MARKER
                  // =========================
                  if (widget.userLocation != null)
                    Marker(
                      point: widget.userLocation!,
                      width: 90,
                      height: 90,

                      child: Column(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 5,
                            ),

                            decoration: BoxDecoration(
                              color: Colors.blue,
                              borderRadius: BorderRadius.circular(12),

                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.15),
                                  blurRadius: 6,
                                ),
                              ],
                            ),

                            child: const Text(
                              'Lokasi Saya',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),

                          const SizedBox(height: 4),

                          Container(
                            width: 26,
                            height: 26,

                            decoration: BoxDecoration(
                              color: Colors.blue,
                              shape: BoxShape.circle,

                              border: Border.all(color: Colors.white, width: 4),

                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.2),
                                  blurRadius: 8,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                  // =========================
                  // RESIDENCE MARKERS
                  // =========================
                  ...widget.residences
                      .where(
                        (residence) =>
                            residence.latitude != 0 && residence.longitude != 0,
                      )
                      .map(
                        (residence) => Marker(
                          point: LatLng(
                            residence.latitude,
                            residence.longitude,
                          ),

                          width: 100,
                          height: 100,

                          child: GestureDetector(
                            onTap: () async {
                              await createRoute(residence);
                            },

                            child: Column(
                              children: [
                                // LABEL
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 6,
                                  ),

                                  decoration: BoxDecoration(
                                    color: const Color(0xFF6F4E37),

                                    borderRadius: BorderRadius.circular(14),

                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withOpacity(0.15),

                                        blurRadius: 8,

                                        offset: const Offset(0, 4),
                                      ),
                                    ],
                                  ),

                                  child: Text(
                                    residence.name,
                                    maxLines: 1,

                                    overflow: TextOverflow.ellipsis,

                                    style: const TextStyle(
                                      color: Colors.white,

                                      fontSize: 11,

                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),

                                const SizedBox(height: 4),

                                // PIN
                                Container(
                                  width: 42,
                                  height: 42,

                                  decoration: BoxDecoration(
                                    color: const Color(0xFF6F4E37),

                                    shape: BoxShape.circle,

                                    border: Border.all(
                                      color: Colors.white,

                                      width: 3,
                                    ),

                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withOpacity(0.2),

                                        blurRadius: 10,

                                        offset: const Offset(0, 5),
                                      ),
                                    ],
                                  ),

                                  child: const Icon(
                                    Icons.home_rounded,
                                    color: Colors.white,
                                    size: 22,
                                  ),
                                ),

                                // TAIL
                                Container(
                                  width: 4,
                                  height: 12,
                                  color: const Color(0xFF6F4E37),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                ],
              ),
            ],
          ),
        ),

        // =========================
        // BUTTON MY LOCATION
        // =========================
        Positioned(
          right: 16,
          bottom: 16,

          child: FloatingActionButton(
            backgroundColor: const Color(0xFF6F4E37),

            onPressed: moveToMyLocation,

            child: const Icon(Icons.my_location, color: Colors.white),
          ),
        ),

        // =========================
        // LOADING ROUTE
        // =========================
        if (isLoadingRoute)
          Container(
            color: Colors.black.withOpacity(0.2),

            child: const Center(
              child: CircularProgressIndicator(color: Color(0xFF6F4E37)),
            ),
          ),
      ],
    );
  }
}
