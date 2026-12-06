import 'package:avatar_better/profile/profile.dart';
import 'package:avatar_better/src/tools/gradient_circle_painter.dart';
import 'package:avatar_better/src/widget/avatar_content.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

class MultiPlatform extends StatelessWidget {
  /// Represents a profile widget.
  final Profile profile;

  /// Represents the image bytes for web.
  final Uint8List? imageBytesWeb;

  const MultiPlatform({
    super.key,
    required this.profile,
    required this.imageBytesWeb,
  });

  ImageProvider? get _imageProvider {
    if (imageBytesWeb != null) {
      return MemoryImage(Uint8List.fromList(imageBytesWeb!));
    }
    if (profile.imageNetwork != null) {
      return NetworkImage(profile.imageNetwork!);
    }
    if (profile.image != null) {
      return AssetImage(profile.image!);
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    Widget avatar = Material(
      type: MaterialType.circle,
      elevation: profile.elevation,
      shadowColor: profile.shadowColor,
      color: Colors.transparent,
      child: Container(
        alignment: Alignment.center,
        height: profile.radius != null ? profile.radius! * 2.2 : 35,
        width: profile.radius != null ? profile.radius! * 2.2 : 35,
        decoration: BoxDecoration(
          color: profile.backgroundColor,
          gradient: profile.gradientBackgroundColor,
          shape: BoxShape.circle,
        ),
        child: AvatarContent(
          image: _imageProvider,
          text: profile.text,
          style: profile.style,
          child: profile.child,
        ),
      ),
    );

    if (profile.isBorderAvatar) {
      avatar = CustomPaint(
        painter: GradientCirclePainter(
          gradientColors: profile.gradientWidthBorder,
          withBorder: profile.widthBorder,
        ),
        child: avatar,
      );
    }

    return avatar;
  }
}
