import 'package:flutter/material.dart';
import 'package:latlong2/latlong.dart';

import '../models/residence_model.dart';
import '../services/location_service.dart';
import '../services/recidence_service.dart';
import '../widgets/map_widget.dart';
import '../widgets/recidece_card.dart';
import 'detail_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final residenceService = ResidenceService();

  List<ResidenceModel> residences = [];

  bool isLoading = true;

  // =========================
  // USER LOCATION
  // =========================
  LatLng? currentLocation;

  @override
  void initState() {
    super.initState();

    getResidences();
    getUserLocation();
  }

  // =========================
  // GET USER LOCATION
  // =========================
  Future<void> getUserLocation() async {
    try {
      final position = await LocationService.getCurrentLocation();

      setState(() {
        currentLocation = LatLng(position.latitude, position.longitude);
      });
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  // =========================
  // GET RESIDENCES
  // =========================
  Future<void> getResidences() async {
    try {
      final result = await residenceService.getResidences();

      setState(() {
        residences = result;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        isLoading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(backgroundColor: Colors.brown, content: Text(e.toString())),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5EFE6),

      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xFF6F4E37),

        title: const Text(
          'Pemetaan Kos',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            letterSpacing: 1,
          ),
        ),
      ),

      body: isLoading
          ? const Center(
              child: CircularProgressIndicator(color: Color(0xFF6F4E37)),
            )
          : RefreshIndicator(
              color: const Color(0xFF6F4E37),
              onRefresh: getResidences,

              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    const SizedBox(height: 24),

                    // HERO SECTION
                    Container(
                      width: double.infinity,
                      margin: const EdgeInsets.symmetric(horizontal: 20),

                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 22,
                      ),

                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,

                          colors: [Color(0xFF6F4E37), Color(0xFF8D6E63)],
                        ),

                        borderRadius: BorderRadius.circular(28),

                        boxShadow: [
                          BoxShadow(
                            color: Colors.brown.withOpacity(0.18),
                            blurRadius: 14,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),

                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,

                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              const Text(
                                'Temukan Kos',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 16,
                                ),
                              ),

                              const SizedBox(height: 6),

                              const Text(
                                'Terbaik Untukmu',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 26,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),

                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 18,
                              vertical: 12,
                            ),

                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.15),

                              borderRadius: BorderRadius.circular(18),
                            ),

                            child: Column(
                              children: [
                                const Icon(
                                  Icons.home_work_rounded,
                                  color: Colors.white,
                                ),

                                const SizedBox(height: 6),

                                Text(
                                  '${residences.length}',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 28),

                    // MAP TITLE
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20),

                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,

                        children: [
                          Text(
                            'Peta Lokasi',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF4E342E),
                            ),
                          ),

                          Icon(Icons.map_rounded, color: Color(0xFF6F4E37)),
                        ],
                      ),
                    ),

                    const SizedBox(height: 14),

                    // MAP
                    Container(
                      height: 250,
                      margin: const EdgeInsets.symmetric(horizontal: 20),

                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(24),

                        boxShadow: [
                          BoxShadow(
                            color: Colors.brown.withOpacity(0.15),
                            blurRadius: 12,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),

                      clipBehavior: Clip.hardEdge,

                      child: MapWidget(
                        residences: residences,
                        userLocation: currentLocation,
                      ),
                    ),

                    const SizedBox(height: 28),

                    // LIST TITLE
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20),

                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,

                        children: [
                          Text(
                            'Daftar Kos',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF4E342E),
                            ),
                          ),

                          Icon(
                            Icons.apartment_rounded,
                            color: Color(0xFF6F4E37),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 10),

                    // LIST
                    residences.isEmpty
                        ? const Padding(
                            padding: EdgeInsets.all(40),

                            child: Center(
                              child: Text(
                                'Belum ada data kos',
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.grey,
                                ),
                              ),
                            ),
                          )
                        : ListView.builder(
                            itemCount: residences.length,
                            shrinkWrap: true,

                            physics: const NeverScrollableScrollPhysics(),

                            padding: const EdgeInsets.only(bottom: 24),

                            itemBuilder: (context, index) {
                              final residence = residences[index];

                              return Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 20,
                                  vertical: 8,
                                ),

                                child: GestureDetector(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) =>
                                            DetailPage(residence: residence),
                                      ),
                                    );
                                  },

                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: Colors.white,

                                      borderRadius: BorderRadius.circular(22),

                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.brown.withOpacity(0.08),

                                          blurRadius: 10,

                                          offset: const Offset(0, 5),
                                        ),
                                      ],
                                    ),

                                    child: ResidenceCard(residence: residence),
                                  ),
                                ),
                              );
                            },
                          ),
                  ],
                ),
              ),
            ),
    );
  }
}
