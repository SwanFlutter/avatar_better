import 'dart:io';

import 'package:avatar_better/profile/profile.dart';
import 'package:avatar_better/src/widget/avatar_content.dart';
import 'package:material_ui/material_ui.dart';

class NoneBorderAvatar extends StatelessWidget {
  const NoneBorderAvatar({
    super.key,
    required this.widget,
    required this.image,
  });

  /// [widget]: The widget for the profile.
  final Profile widget;

  /// [image]: The image picked by the user, if any.
  final File? image;

  ImageProvider? get _imageProvider {
    if (image != null) return FileImage(image!);
    if (widget.imageNetwork != null) return NetworkImage(widget.imageNetwork!);
    if (widget.image != null) return AssetImage(widget.image!);
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      type: MaterialType.circle,
      elevation: widget.elevation,
      shadowColor: widget.shadowColor,
      color: Colors.transparent,
      child: Container(
        alignment: Alignment.center,
        height: widget.radius != null ? widget.radius! * 2.2 : 35,
        width: widget.radius != null ? widget.radius! * 2.2 : 35,
        decoration: BoxDecoration(
          color: widget.backgroundColor,
          gradient: widget.gradientBackgroundColor,
          shape: BoxShape.circle,
        ),
        child: AvatarContent(
          image: _imageProvider,
          text: widget.text,
          style: widget.style,
          child: widget.child,
        ),
      ),
    );
  }
}
