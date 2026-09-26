import 'package:flutter/material.dart';
import 'package:flutter_application_1/Cubit/users_cubit.dart';
import 'package:flutter_application_1/Cubit/users_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocProvider(
        create: (context) => UsersCubit()..callusers(),
        child: BlocBuilder<UsersCubit, UsersState>(
          builder: (BuildContext context, UsersState state) {
            if (state is LoadingUser) {
              return Center(child: CircularProgressIndicator());
            } else if (state is FilareGetUser) {
              return Text(state.errormessage.toString());
            } else if (state is SuccessGetUser) {
              return ListView.separated(
                separatorBuilder: (context, index) => Divider(height: 2,),
                itemCount: state.allusers.length,
                itemBuilder: (context, index) {
                  var user = state.allusers.elementAt(index);
                  return ListTile(
                    title: Text(user.title),
                    subtitle: Text(user.description),
                  );
                },
              );
            } else {
              return SizedBox(height: 5);
            }
          },
        ),
      ),
    );
  }
}
