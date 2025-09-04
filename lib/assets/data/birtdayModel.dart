class BirtdayModel {
  String? title;
  String? description;
  DateTime? date; // String yerine DateTime

  BirtdayModel({this.title, this.description, this.date});

  factory BirtdayModel.fromJson(Map<String, dynamic> json) {
    return BirtdayModel(
      title: json['title'] as String?,
      description: json['description'] as String?,
      date: json['date'] != null ? DateTime.parse(json['date']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'description': description,
      'date': date?.toIso8601String(),
    };
  }
}
