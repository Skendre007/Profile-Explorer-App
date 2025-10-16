import 'package:flutter/material.dart';

class HeartButton extends StatefulWidget {
  final bool isLiked;
  final VoidCallback onTap;

  const HeartButton({
    super.key,
    required this.isLiked,
    required this.onTap,
  });

  @override
  State<HeartButton> createState() => _HeartButtonState();
}

class _HeartButtonState extends State<HeartButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
      lowerBound: 0.8,
      upperBound: 1.1,
    );
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(covariant HeartButton oldWidget) {
    super.didUpdateWidget(oldWidget);
     if (widget.isLiked && !_ctrl.isAnimating) {
      _ctrl.forward().then((_) => _ctrl.reverse());
    }
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _ctrl.drive(Tween(begin: 1.0, end: 1.1)),
      child: IconButton(
        onPressed: () {
          widget.onTap();
           if (!widget.isLiked) {
            _ctrl.forward().then((_) => _ctrl.reverse());
          }
        },
        icon: Icon(
          widget.isLiked ? Icons.favorite : Icons.favorite_border,
          color: widget.isLiked ? Colors.redAccent : Colors.grey[400],
          size: 28,
        ),
      ),
    );
  }
}
