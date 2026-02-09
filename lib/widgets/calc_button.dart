import 'package:flutter/material.dart';

class CalcButton extends StatefulWidget {
  final String text;
  final VoidCallback onTap;
  final Color? color;
  final double height;
  final bool isGradient;
  final List<Color>? gradientColors;

  const CalcButton({
    super.key,
    required this.text,
    required this.onTap,
    this.color,
    this.height = 64,
    this.isGradient = false,
    this.gradientColors,
  });

  @override
  State<CalcButton> createState() => _CalcButtonState();
}

class _CalcButtonState extends State<CalcButton> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.height,
      child: GestureDetector(
        onTapDown: (_) => setState(() => _isPressed = true),
        onTapUp: (_) {
          setState(() => _isPressed = false);
          widget.onTap();
        },
        onTapCancel: () => setState(() => _isPressed = false),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: widget.isGradient ? null : (widget.color ?? const Color(0xFF1E293B)),
            gradient: widget.isGradient
                ? LinearGradient(
                    colors: widget.gradientColors ?? [
                      const Color(0xFF3B82F6),
                      const Color(0xFF1E40AF),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  )
                : null,
            borderRadius: BorderRadius.circular(18),
            boxShadow: _isPressed
                ? []
                : [
                    BoxShadow(
                      color: (widget.isGradient
                              ? const Color(0xFF3B82F6)
                              : (widget.color ?? const Color(0xFF1E293B)))
                          .withOpacity(0.3),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
          ),
          transform: Matrix4.identity()..scale(_isPressed ? 0.95 : 1.0),
          child: Text(
            widget.text,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: Colors.white,
              shadows: _isPressed
                  ? []
                  : [
                      Shadow(
                        color: Colors.black.withOpacity(0.3),
                        offset: const Offset(0, 2),
                        blurRadius: 4,
                      ),
                    ],
            ),
          ),
        ),
      ),
    );
  }
}
