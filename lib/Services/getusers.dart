import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter_application_1/Models/users_model.dart';

Future<Either<String, List<UsersModel>>> getUsers() async {
  var dio = Dio();
  try {
    var response = await dio.get('https://dummyjson.com/products');

   final List<UsersModel> userslist = [];

    for (var users in response.data['products']) {
      userslist.add(UsersModel.fromJson(users));
    }
  return  right(userslist);
  } on DioException catch(e){
    return left(e.toString());
  }catch (e) {
    return left(e.toString());
  }
}
