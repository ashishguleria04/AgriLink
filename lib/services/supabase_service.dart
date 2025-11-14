import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  final SupabaseClient _client = Supabase.instance.client;

  Future<List<Map<String, dynamic>>> fetchCrops() async {
    final response = await _client.from('crops').select();
    return List<Map<String, dynamic>>.from(response);
  }

  Future<void> addCrop(String name, double price, String farmer) async {
    await _client.from('crops').insert({
      'name': name,
      'price': price,
      'farmer': farmer,
    });
  }

  Future<void> updateCrop(int id, double newPrice) async {
    await _client.from('crops').update({'price': newPrice}).eq('id', id);
  }

  Future<void> deleteCrop(int id) async {
    await _client.from('crops').delete().eq('id', id);
  }
}