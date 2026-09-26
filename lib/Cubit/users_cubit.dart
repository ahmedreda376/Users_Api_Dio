import 'package:flutter_application_1/Cubit/users_state.dart';
import 'package:flutter_application_1/Services/getusers.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UsersCubit extends Cubit<UsersState> {
  UsersCubit() : super(InitialUser());

  Future<void> callusers() async {
    emit(LoadingUser());
    var result = await getUsers();

    result.fold(
      (error) {
        emit(FilareGetUser(errormessage: error));
      },
      (users) {
        emit(SuccessGetUser(allusers: users));
      },
    );
  }
}
