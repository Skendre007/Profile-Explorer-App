import '../../data/models/user_model.dart';
import '../../data/remot/random_user_api.dart';

class UserRepository {
  final RandomUserApi api;

  UserRepository({RandomUserApi? api}) : api = api ?? RandomUserApi();

   Future<List<UserModel>> getUsers() async {
    return await api.fetchUsers();
  }
}
