import 'facility_model.dart';

class ResidenceModel {
  final int id;
  final String name;
  final String address;
  final String description;
  final int price;
  final double rating;
  final String type;
  final String? imageUrl;

  final double latitude;
  final double longitude;

  final List<FacilityModel> facilities;

  ResidenceModel({
    required this.id,
    required this.name,
    required this.address,
    required this.description,
    required this.price,
    required this.rating,
    required this.type,
    required this.latitude,
    required this.longitude,
    this.imageUrl,
    required this.facilities,
  });

  factory ResidenceModel.fromJson(Map<String, dynamic> json) {
    return ResidenceModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      address: json['address'] ?? '',
      description: json['description'] ?? '',
      price: json['price'] ?? 0,
      rating: (json['rating'] ?? 0).toDouble(),
      type: json['type'] ?? '',
      imageUrl: json['image_url'],
      latitude: (json['latitude'] ?? 0).toDouble(),
      longitude: (json['longitude'] ?? 0).toDouble(),

      facilities: json['residence_facilities'] != null
          ? (json['residence_facilities'] as List)
                .map((item) => FacilityModel.fromJson(item['facilities']))
                .toList()
          : [],
    );
  }
}
