import 'package:flutter/material.dart';
import '../models/user.dart';
import '../utils/validators.dart';

class UserForm extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController fullNameController;
  final TextEditingController emailController;
  final TextEditingController avatarController;
  final UserModel? editingUser;
  final VoidCallback onTapAvatar;
  final VoidCallback onSubmit;
  final VoidCallback onCancel;

  const UserForm({
    super.key,
    required this.formKey,
    required this.fullNameController,
    required this.emailController,
    required this.avatarController,
    required this.editingUser,
    required this.onTapAvatar,
    required this.onSubmit,
    required this.onCancel,
  });

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Column(
        children: <Widget>[
          TextFormField(
            key: const Key('input_fullname'),
            controller: fullNameController,
            decoration: const InputDecoration(
              labelText: 'Họ và tên',
              hintText: 'Nhập họ và tên',
              border: OutlineInputBorder(),
            ),
            validator: UserValidators.validateFullName,
          ),
          const SizedBox(height: 8),
          TextFormField(
            key: const Key('input_email'),
            controller: emailController,
            decoration: const InputDecoration(
              labelText: 'Email',
              hintText: 'example@gmail.com',
              border: OutlineInputBorder(),
            ),
            validator: UserValidators.validateEmail,
          ),
          const SizedBox(height: 8),
          TextFormField(
            key: const Key('input_avatar'),
            controller: avatarController,
            readOnly: true,
            decoration: const InputDecoration(
              labelText: 'Avatar',
              hintText: 'Chọn ảnh',
              border: OutlineInputBorder(),
              suffixIcon: Icon(Icons.image_outlined),
            ),
            onTap: onTapAvatar,
            validator: UserValidators.validateAvatar,
          ),
          const SizedBox(height: 10),
          Row(
            children: <Widget>[
              Expanded(
                child: ElevatedButton(
                  key: const Key('btn_add_user'),
                  onPressed: onSubmit,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF0D47A1),
                    foregroundColor: Colors.white,
                    minimumSize: const Size.fromHeight(52),
                    textStyle: const TextStyle(
                      fontWeight: FontWeight.w900,
                      fontSize: 16,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text(editingUser == null ? 'ADD USER' : 'UPDATE USER'),
                ),
              ),
              if (editingUser != null) ...<Widget>[
                const SizedBox(width: 8),
                OutlinedButton(
                  key: const Key('btn_cancel_edit'),
                  onPressed: onCancel,
                  child: const Text('CANCEL'),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}
