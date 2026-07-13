import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../models/user.dart';
import '../repositories/sqlite_user_repository.dart';
import '../repositories/user_repository.dart';

part 'user_view_model.g.dart';

class UserState {
  final List<UserModel> items;
  final bool isLoading;

  const UserState({
    this.items = const <UserModel>[],
    this.isLoading = false,
  });

  UserState copyWith({
    List<UserModel>? items,
    bool? isLoading,
  }) {
    return UserState(
      items: items ?? this.items,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

@riverpod
UserRepository userRepository(UserRepositoryRef ref) {
  return SqliteUserRepository();
}

@riverpod
class UserViewModel extends _$UserViewModel {
  @override
  UserState build() {
    Future.microtask(() => loadUsers());
    return const UserState(isLoading: true);
  }

  Future<void> loadUsers() async {
    state = state.copyWith(isLoading: true);
    try {
      final repository = ref.read(userRepositoryProvider);
      final users = await repository.getUsers();
      state = UserState(items: users, isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false);
    }
  }

  Future<void> addUser({
    required String fullName,
    required String email,
    required String avatar,
  }) async {
    final newId = state.items.isEmpty
        ? 1
        : state.items
                .map((e) => e.id)
                .reduce((value, element) => value > element ? value : element) +
            1;

    final newUser = UserModel(
      id: newId,
      fullName: fullName,
      email: email,
      avatar: avatar,
    );

    final repository = ref.read(userRepositoryProvider);
    await repository.addUser(newUser);

    state = state.copyWith(items: [...state.items, newUser]);
  }

  Future<void> updateUser(UserModel user) async {
    final repository = ref.read(userRepositoryProvider);
    await repository.updateUser(user);
    state = state.copyWith(
      items:
          state.items.map((item) => item.id == user.id ? user : item).toList(),
    );
  }

  Future<void> deleteUser(int id) async {
    final repository = ref.read(userRepositoryProvider);
    await repository.deleteUser(id);
    state = state.copyWith(
      items: state.items.where((item) => item.id != id).toList(),
    );
  }
}
