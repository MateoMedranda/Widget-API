import 'package:flutter/material.dart';

// Texto simple
class TextAtom extends StatelessWidget {
  final String text;
  final TextStyle? style;
  final TextAlign textAlign;

  const TextAtom(
    this.text, {
    this.style,
    this.textAlign = TextAlign.left,
    super.key,
  }) : super();

  @override
  Widget build(BuildContext context) {
    return Text(text, style: style, textAlign: textAlign);
  }
}

// Botón simple
class ButtonAtom extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  final Color backgroundColor;
  final Color textColor;
  final double borderRadius;

  const ButtonAtom({
    required this.label,
    required this.onPressed,
    this.backgroundColor = Colors.blue,
    this.textColor = Colors.white,
    this.borderRadius = 8.0,
    super.key,
  }) : super();

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      ),
      child: TextAtom(
        label,
        style: TextStyle(color: textColor, fontWeight: FontWeight.bold),
      ),
    );
  }
}

// Campo de búsqueda
class SearchFieldAtom extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final ValueChanged<String> onChanged;
  final VoidCallback? onSubmitted;

  const SearchFieldAtom({
    required this.controller,
    this.hintText = 'Buscar...',
    required this.onChanged,
    this.onSubmitted,
    super.key,
  }) : super();

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      onChanged: onChanged,
      onSubmitted: (_) => onSubmitted?.call(),
      decoration: InputDecoration(
        hintText: hintText,
        prefixIcon: const Icon(Icons.search),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }
}

// Tarjeta simple
class CardAtom extends StatelessWidget {
  final Widget child;
  final EdgeInsets padding;
  final Color backgroundColor;
  final double elevation;
  final double borderRadius;

  const CardAtom({
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.backgroundColor = Colors.white,
    this.elevation = 2,
    this.borderRadius = 12,
    super.key,
  }) : super();

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: elevation,
      color: backgroundColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      child: Padding(padding: padding, child: child),
    );
  }
}

// Icono simple
class IconAtom extends StatelessWidget {
  final IconData icon;
  final Color color;
  final double size;

  const IconAtom(
    this.icon, {
    this.color = Colors.blue,
    this.size = 24,
    super.key,
  }) : super();

  @override
  Widget build(BuildContext context) {
    return Icon(icon, color: color, size: size);
  }
}

// Espaciador
class SpacerAtom extends StatelessWidget {
  final double height;
  final double? width;

  const SpacerAtom({this.height = 16, this.width, super.key}) : super();

  @override
  Widget build(BuildContext context) {
    return SizedBox(height: height, width: width);
  }
}
