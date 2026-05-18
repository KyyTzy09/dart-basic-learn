import 'dart:convert';

import 'package:http/http.dart' as http;
import '../models/comic_model.dart';
import '../models/response_model.dart';

class ComicService  {
  Future<ResponseModel<List<ComicModel>>> getComics() async {
    final response = await http.get(
      Uri.parse(
        "https://api.shngm.io/v1/manga/list?format=manhwa&page=1&page_size=20&is_recommended=true&sort=latest&sort_order=desc",
      ),
    );

    if (response.statusCode == 200) {
      final json = jsonDecode(response.body);
      return ResponseModel<List<ComicModel>>.fromJson(
        json,
        (data) => (data as List).map((e) => ComicModel.fromJson(e)).toList(),
        (meta) => Meta.fromJson(json["meta"]),
      );
    } else {
      throw Exception('Failed to fetch data');
    }
  }
}
