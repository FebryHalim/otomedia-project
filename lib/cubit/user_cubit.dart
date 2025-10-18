import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/database_helper.dart';
import '../data/user_model.dart';
import 'user_state.dart';

class UserCubit extends Cubit<UserState> {
  final db = DatabaseHelper();

  UserCubit() : super(UserInitial());

  Future<void> loadUsers() async {
    emit(UserLoading());
    try {
      final users = await db.getUsers();
      emit(UserLoaded(users));
    } catch (e) {
      emit(UserError(e.toString()));
    }
  }

  Future<void> addUser(UserModel user) async {
    await db.insertUser(user);
    loadUsers();
  }

  Future<void> updateUser(UserModel user) async {
    await db.updateUser(user);
    loadUsers();
  }

  Future<void> deleteUser(int id) async {
    await db.deleteUser(id);
    loadUsers();
  }
}
