import 'package:flutter_application_1/Models/users_model.dart';

abstract class UsersState {}

class InitialUser extends UsersState {}

class LoadingUser extends UsersState {}

class SuccessGetUser extends UsersState {
  final List<UsersModel> allusers;
  SuccessGetUser({required this.allusers});
}

class FilareGetUser extends UsersState {
  final String errormessage;
  FilareGetUser({required this.errormessage});
}
