import 'package:json_annotation/json_annotation.dart';

part 'experience.g.dart';

/// Portfolio project synchronized with the Django REST Framework API.
@JsonSerializable(fieldRename: FieldRename.snake)
class Experience {
  const Experience({
    required this.title,
    required this.description,
    required this.category,
    required this.startedAt,

    required this.endedAt,
    required this.thumbnail,
    this.id,
  });

  factory Experience.fromJson(Map<String, dynamic> json) =>
      _$ExperienceFromJson(json);

  @JsonKey(includeToJson: false)
  final String? id;
  final String title;

  final String description;
  final String category;
  final String startedAt;

  @JsonKey(defaultValue: '')
  final String? endedAt;
  final String thumbnail;

  Map<String, dynamic> toJson() => _$ExperienceToJson(this);
}
