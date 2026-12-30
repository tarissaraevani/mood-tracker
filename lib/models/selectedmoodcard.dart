import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SelectedMoodCard extends StatelessWidget {
  final String mood;
  final String title;
  final Color color;

  const SelectedMoodCard({
    super.key,
    required this.mood,
    required this.title,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 106,
      height: 100,
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color, width: 2),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 4,
        children: [
          SvgPicture.asset(
            mood,
            width: 44,
            height: 44,
          ),
          Text(
            title,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: Color(0xFF111827),
            ),
          ),
        ],
      ),
    );
  }
}
