import 'package:async_notifier_provider/api_service.dart';
import 'package:async_notifier_provider/user_model.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final userProvider = AsyncNotifierProvider<UserNotifier, List<UserModel>>(
  UserNotifier.new,
);

class UserNotifier extends AsyncNotifier<List<UserModel>> {
  @override
  Future<List<UserModel>> build() {
    final Dio dio = Dio();

    final api = ApiService(dio);

    return api.getUsers();
  }
}
