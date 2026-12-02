import 'package:flutter/material.dart';

/// Editor screens ka bottom bar: barabar width ke buttons, beech me patli
/// lines, aur system navigation bar ke upar (SafeArea).
final ButtonStyle bottomButtonStyle = ElevatedButton.styleFrom(
  backgroundColor: Colors.white,
  elevation: 0,
  padding: EdgeInsets.zero,
  shape: const RoundedRectangleBorder(),
);

class BottomButtonsBar extends StatelessWidget {
  final double height;
  final List<Widget> children;

  const BottomButtonsBar({
    Key? key,
    required this.height,
    required this.children,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final divider = BorderSide(color: Colors.grey.shade300, width: 1);
    return SafeArea(
      top: false,
      child: Container(
        height: height,
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border(top: divider),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (int i = 0; i < children.length; i++)
              Expanded(
                child: DecoratedBox(
                  position: DecorationPosition.foreground, // line button ke upar dikhe
                  decoration: BoxDecoration(
                    border: i == 0 ? null : Border(left: divider),
                  ),
                  child: children[i],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
