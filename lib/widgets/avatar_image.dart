import 'package:flutter/material.dart';

const defaultAvatarPath = 'assets/default_avatar.jpg';

class AvatarImage extends StatelessWidget {
  const AvatarImage({
    super.key,
    this.avatar,
    this.radius = 24,
  });

  final String? avatar;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final value = avatar?.trim() ?? '';
    final isAsset = value.startsWith('assets/');
    final shouldShowDefaultAsset = value.isEmpty || value == defaultAvatarPath;

    return CircleAvatar(
      radius: radius,
      child: shouldShowDefaultAsset
          ? ClipOval(
              child: Image.asset(
                defaultAvatarPath,
                width: radius * 2,
                height: radius * 2,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) =>
                    _AvatarPlaceholder(radius: radius),
              ),
            )
          : (isAsset
              ? ClipOval(
                  child: Image.asset(
                    value,
                    width: radius * 2,
                    height: radius * 2,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) =>
                        _AvatarPlaceholder(radius: radius),
                  ),
                )
              : _AvatarPlaceholder(radius: radius)),
    );
  }
}

class _AvatarPlaceholder extends StatelessWidget {
  const _AvatarPlaceholder({required this.radius});

  final double radius;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: radius * 2,
      height: radius * 2,
      color: Theme.of(context).colorScheme.primaryContainer,
      alignment: Alignment.center,
      child: Icon(
        Icons.person,
        size: radius,
        color: Theme.of(context).colorScheme.onPrimaryContainer,
      ),
    );
  }
}
