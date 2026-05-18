class ComicModel {
  final String? title;
  final int? rank;
  final double? userRate;
  final int? viewCount;
  final bool? isRecommended;
  final DateTime? createdAt;

  ComicModel({
    this.title,
    this.rank,
    this.userRate,
    this.viewCount,
    this.isRecommended,
    this.createdAt,
  });

  factory ComicModel.fromJson(Map<String, dynamic> json) {
    return ComicModel(
      title: json['title'],
      rank: json['rank'] is int
          ? json['rank']
          : int.tryParse(json['rank']?.toString() ?? ''),
      userRate: (json['user_rate'] as num?)?.toDouble(),
      viewCount: json['view_count'] is int
          ? json['view_count']
          : int.tryParse(json['view_count']?.toString() ?? ''),
      isRecommended: json['is_recommended'] == true,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : null,
    );
  }
}


// export interface ComicType {
//     alternative_title: string;
//     bookmark_count: number;
//     country_id: "KR" | "JP" | "CN";

//     cover_image_url: string;
//     cover_portrait_url: string;

//     created_at: string;
//     deleted_at: string | null;

//     description: string;
//     is_recommended: boolean;

//     latest_chapter_id: string;
//     latest_chapter_number: number;
//     latest_chapter_time: string;

//     manga_id: string;
//     rank: number;
//     release_year: string;
//     status: number;

//     taxonomy: Taxonomy;

//     title: string;

//     updated_at: string;

//     user_rate: number;
//     view_count: number;
// }