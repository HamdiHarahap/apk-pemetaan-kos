import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/route_point_model.dart';

class RouteService {
  static Future<List<RoutePointModel>> getRoute({
    required double startLat,
    required double startLng,
    required double endLat,
    required double endLng,
  }) async {
    final url =
        'https://router.project-osrm.org/route/v1/driving/'
        '$startLng,$startLat;'
        '$endLng,$endLat'
        '?overview=full&geometries=geojson';

    final response = await http.get(Uri.parse(url));

    final data = jsonDecode(response.body);

    final coordinates = data['routes'][0]['geometry']['coordinates'];

    return coordinates
        .map<RoutePointModel>((coord) => RoutePointModel.fromJson(coord))
        .toList();
  }
}
