import 'package:json_annotation/json_annotation.dart';

part 'user_model.g.dart';

// must be exact file name then .g.dart

@JsonSerializable()
class UserModel {
  int id;
  String name;
  String email;

  UserModel({required this.id, required this.name, required this.email});

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);

  Map<String, dynamic> toJson() => _$UserModelToJson(this);
}

// The command ->  fvm dart run build_runner build
