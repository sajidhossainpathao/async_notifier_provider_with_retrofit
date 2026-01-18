import 'package:async_notifier_provider/user_model.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

part 'api_service.g.dart';

@RestApi(baseUrl: "https://jsonplaceholder.typicode.com/")
abstract class ApiService {
  factory ApiService(Dio dio) = _ApiService;

  @GET("/users")
  Future<List<UserModel>> getUsers();
}

// run command -> fvm dart run build_runner build
