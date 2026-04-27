import 'package:supabase_flutter/supabase_flutter.dart';

class TechService {
  final supabase = Supabase.instance.client;

  Future<List<dynamic>> getTechnologies() async {
    final response = await supabase.from('technologies').select();
    return response;
  }
}
