import 'package:flutter/material.dart';

class UpperRow extends StatelessWidget {
  final Icon? middleIcon;
  final Icon? rightIcon;
  final VoidCallback? onLeftTap; // custom behavior (optional)

  const UpperRow({super.key, this.onLeftTap, this.middleIcon, this.rightIcon});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.transparent,
      padding: const EdgeInsets.all(10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          InkWell(
            onTap: onLeftTap ?? () => Navigator.pop(context),
            child: const Icon(Icons.arrow_back, color: Colors.white, size: 26),
          ),

          if (middleIcon != null) middleIcon!,

          if (rightIcon != null) rightIcon!,
        ],
      ),
    );
  }
}
