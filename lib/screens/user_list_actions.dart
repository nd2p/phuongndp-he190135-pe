part of 'user_list_screen.dart';

extension on _UserListScreenState {
  void showAvatarSelectionDialog() {
    showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Chọn ảnh đại diện'),
          content: SizedBox(
            width: double.maxFinite,
            child: GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              children: <String>[
                'assets/default_avatar.jpg',
                'assets/ava1.webp',
                'assets/ava2.webp',
                'assets/ava3.webp',
              ].map((path) {
                final isSelected = _avatarController.text == path;
                return GestureDetector(
                  key: Key(
                      'dialog_select_avatar_${path.split('/').last.split('.').first}'),
                  onTap: () {
                    _avatarController.text = path;
                    Navigator.of(context).pop();
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: isSelected ? Colors.blue : Colors.grey.shade300,
                        width: isSelected ? 3 : 1,
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        AvatarImage(
                          avatar: path,
                          radius: 36,
                        ),
                        const SizedBox(height: 6),
                        Text(
                          path.split('/').last,
                          style: const TextStyle(fontSize: 12),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Đóng'),
            ),
          ],
        );
      },
    );
  }

  Future<void> handleSubmit() async {
    if (!_formKey.currentState!.validate()) {
      if (_editingUser != null) {
        _fullNameController.clear();
        _avatarController.clear();
        updateState(() {});
      }
      return;
    }

    final fullName = _fullNameController.text.trim();
    final email = _emailController.text.trim();
    final avatar = _avatarController.text.trim();

    if (_editingUser == null) {
      await ref.read(userViewModelProvider.notifier).addUser(
            fullName: fullName,
            email: email,
            avatar: avatar,
          );
    } else {
      await ref.read(userViewModelProvider.notifier).updateUser(
            _editingUser!.copyWith(
              fullName: fullName,
              email: email,
              avatar: avatar,
            ),
          );
    }

    _formKey.currentState?.reset();
    _fullNameController.clear();
    _emailController.clear();
    _avatarController.clear();
    updateState(() {
      _editingUser = null;
    });
  }

  void startEdit(UserModel user) {
    updateState(() {
      _editingUser = user;
      _fullNameController.text = user.fullName;
      _emailController.text = user.email;
      _avatarController.text = user.avatar;
    });
  }

  void cancelEdit() {
    _formKey.currentState?.reset();
    _fullNameController.clear();
    _emailController.clear();
    _avatarController.clear();
    updateState(() {
      _editingUser = null;
    });
  }

  Future<void> confirmDelete(UserModel user) async {
    return showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          key: const Key('delete_confirm_dialog'),
          title: const Text('Xác nhận xoá'),
          content: const Text('Bạn có chắc chắn muốn xoá người dùng này?'),
          actions: <Widget>[
            TextButton(
              key: const Key('btn_cancel_delete'),
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Huỷ'),
            ),
            TextButton(
              key: const Key('btn_confirm_delete'),
              onPressed: () {
                ref.read(userViewModelProvider.notifier).deleteUser(user.id);
                Navigator.of(context).pop();
              },
              child: const Text('Xoá'),
            ),
          ],
        );
      },
    );
  }

  void openDetail(UserModel user) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => UserDetailScreen(user: user),
      ),
    );
  }
}
