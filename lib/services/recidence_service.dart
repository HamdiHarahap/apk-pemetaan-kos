import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/residence_model.dart';

class ResidenceService {
  final supabase = Supabase.instance.client;

  Future<List<ResidenceModel>> getResidences() async {
    try {
      print('GET DATA');

      final response = await supabase.from('residences_view').select();

      print('RESPONSE: $response');

      return (response as List)
          .map((json) => ResidenceModel.fromJson(json))
          .toList();
    } catch (e) {
      print('ERROR: $e');
      rethrow;
    }
  }

  Future<ResidenceModel> getResidenceById(int id) async {
    final response = await supabase
        .from('residences_view')
        .select('''
        *,
        residence_facilities (
          facilities (*)
        )
      ''')
        .eq('id', id)
        .single();

    return ResidenceModel.fromJson(response);
  }
}
