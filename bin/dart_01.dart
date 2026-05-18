import 'dart:convert';

import 'package:dart_01/data/services/comic_service.dart';

void main(List<String> arguments) async {
  try {
    ComicService comicService = ComicService();
    final response = await comicService.getComics();
    print(
      jsonEncode(
        response.data
            ?.map((e) => {'title': e.title, 'recomended?': e.isRecommended})
            .toList(),
      ),
    );
  } catch (e) {
    print(e);
  }
}
