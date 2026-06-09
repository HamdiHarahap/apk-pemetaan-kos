class RoutePointModel {
  final double latitude;
  final double longitude;

  RoutePointModel({required this.latitude, required this.longitude});

  factory RoutePointModel.fromJson(List<dynamic> coordinates) {
    return RoutePointModel(longitude: coordinates[0], latitude: coordinates[1]);
  }
}
