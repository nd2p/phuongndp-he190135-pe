import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/user.dart';
import '../viewmodels/user_view_model.dart';
import '../widgets/avatar_image.dart';
import '../widgets/user_form.dart';
import '../widgets/user_list.dart';
import 'user_detail_screen.dart';

part 'user_list_actions.dart';

class UserListScreen extends ConsumerStatefulWidget {
  const UserListScreen({super.key});

  @override
  ConsumerState<UserListScreen> createState() => _UserListScreenState();
}

class _UserListScreenState extends ConsumerState<UserListScreen> {
  final _formKey = GlobalKey<FormState>();
  final _fullNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _avatarController = TextEditingController();

  UserModel? _editingUser;

  @override
  void initState() {
    super.initState();
    _avatarController.addListener(_onAvatarChanged);
  }

  void _onAvatarChanged() {
    if (mounted) {
      setState(() {});
    }
  }

  void updateState(VoidCallback fn) {
    if (mounted) {
      setState(fn);
    }
  }

  @override
  void dispose() {
    _avatarController.removeListener(_onAvatarChanged);
    _fullNameController.dispose();
    _emailController.dispose();
    _avatarController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(userViewModelProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('User Manager'),
        actions: const <Widget>[
          Icon(Icons.add),
          SizedBox(width: 16),
        ],
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isLandscape = constraints.maxWidth >= constraints.maxHeight ||
                constraints.maxWidth >= 600;

            if (isLandscape) {
              return Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    SizedBox(
                      width: 320,
                      child: SingleChildScrollView(
                        child: Padding(
                          padding: const EdgeInsets.only(top: 12),
                          child: UserForm(
                            formKey: _formKey,
                            fullNameController: _fullNameController,
                            emailController: _emailController,
                            avatarController: _avatarController,
                            editingUser: _editingUser,
                            onTapAvatar: showAvatarSelectionDialog,
                            onSubmit: handleSubmit,
                            onCancel: cancelEdit,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: UserList(
                        users: state.items,
                        isLandscape: isLandscape,
                        onTapUser: openDetail,
                        onEditUser: startEdit,
                        onDeleteUser: confirmDelete,
                      ),
                    ),
                  ],
                ),
              );
            } else {
              return Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  children: <Widget>[
                    Padding(
                      padding: const EdgeInsets.only(top: 12),
                      child: UserForm(
                        formKey: _formKey,
                        fullNameController: _fullNameController,
                        emailController: _emailController,
                        avatarController: _avatarController,
                        editingUser: _editingUser,
                        onTapAvatar: showAvatarSelectionDialog,
                        onSubmit: handleSubmit,
                        onCancel: cancelEdit,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Expanded(
                      child: UserList(
                        users: state.items,
                        isLandscape: isLandscape,
                        onTapUser: openDetail,
                        onEditUser: startEdit,
                        onDeleteUser: confirmDelete,
                      ),
                    ),
                  ],
                ),
              );
            }
          },
        ),
      ),
    );
  }
}
