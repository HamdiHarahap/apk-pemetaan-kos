import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/facility_model.dart';

class FacilityService {
  final supabase = Supabase.instance.client;

  Future<List<FacilityModel>> getFacilities() async {
    final response = await supabase.from('facilities').select();

    return (response as List)
        .map((json) => FacilityModel.fromJson(json))
        .toList();
  }
}
