class Course {
  final int? id;
  final String code;
  final String title;
  final int credits;
  final String status;

  Course({
    this.id,
    required this.code,
    required this.title,
    required this.credits,
    required this.status,
  });

  factory Course.fromJson(Map<String, dynamic> json) {
    final rawId = json['id'];
    final int? parsedId;
    if (rawId == null) {
      parsedId = null;
    } else if (rawId is int) {
      parsedId = rawId;
    } else {
      final parsed = int.tryParse(rawId.toString());
      if (parsed == null) {
        throw FormatException('Field "id" harus berupa integer, diterima: $rawId');
      }
      parsedId = parsed;
    }


    final rawCode = json['code'];
    if (rawCode is! String || rawCode.trim().isEmpty) {
      throw FormatException(
        'Field "code" wajib berupa String tidak kosong, diterima: $rawCode',
      );
    }

    final rawTitle = json['title'];
    if (rawTitle is! String || rawTitle.trim().isEmpty) {
      throw FormatException(
        'Field "title" wajib berupa String tidak kosong, diterima: $rawTitle',
      );
    }

    final rawCredits = json['credits'];
    if (rawCredits is! int) {
      throw FormatException(
        'Field "credits" wajib berupa integer, diterima: $rawCredits',
      );
    }

    final rawStatus = json['status'];
    if (rawStatus is! String ||
        !const {'planned', 'active', 'done'}.contains(rawStatus)) {
      throw FormatException(
        'Field "status" harus bernilai planned, active, atau done, diterima: $rawStatus',
      );
    }

    return Course(
      id: parsedId,
      code: rawCode,
      title: rawTitle,
      credits: rawCredits,
      status: rawStatus,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'code': code,
      'title': title,
      'credits': credits,
      'status': status,
    };
  }
}
