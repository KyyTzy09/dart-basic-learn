class ResponseModel<T> {
  final String? message;
  final T? data;
  final Meta? meta;
  ResponseModel({this.message, this.data, this.meta});

  factory ResponseModel.fromJson(
    Map<String, dynamic> json,
    T Function(dynamic data) fromJsonT,
    Meta Function(dynamic data) fromJsonMeta,
  ) {
    return ResponseModel(
      message: json['message'],
      data: fromJsonT(json['data']),
      meta: fromJsonMeta(json['meta']),
    );
  }
}

class Meta {
  final String? requestId;
  final int? timestamp;
  final String? processTime;
  final int? page;
  final int? pageSize;
  final int? totalPage;
  final int? totalRecord;
  Meta({
    this.requestId,
    this.timestamp,
    this.processTime,
    this.page,
    this.pageSize,
    this.totalPage,
    this.totalRecord,
  });

  factory Meta.fromJson(Map<String, dynamic> json) {
    return Meta(
      requestId: json['request_id'],
      timestamp: json['timestamp'],
      processTime: json['process_time'],
      page: json['page'],
      pageSize: json['page_size'],
      totalPage: json['total_page'],
      totalRecord: json['total_record'],
    );
  }
}

// export interface Meta {
//     request_id: string;
//     timestamp: number;
//     process_time: string;
//     page: number;
//     page_size: number;
//     total_page: number;
//     total_record: number;
// }

// export interface APIResponse<T> {
//     retcode: number;
//     message: string;
//     meta: Meta;
//     data: T
// }
