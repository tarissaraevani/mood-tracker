import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';

class EditMoodCard extends StatelessWidget {
  final String mood;
  final String title;

  const EditMoodCard({
    super.key,
    required this.mood,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 106,
      height: 100,
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: Color(0xFFFFFFFF),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Color(0xFFE5E7EB), width: 1),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 4,
        children: [
          SvgPicture.asset(mood, width: 44, height: 44),
          Text(
            title,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: Color(0xFF6B7280),
            ),
          ),
        ],
      ),
    );
  }
}
