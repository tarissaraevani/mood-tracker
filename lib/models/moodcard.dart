import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';

class MoodCard extends StatelessWidget {
  final String mood;
  final String title;
  final String time;
  final String text;

  const MoodCard({
    super.key,
    required this.mood,
    required this.title,
    required this.time,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Color(0xFFFFFFFF),
        boxShadow: [
          BoxShadow(
            color: Color(0xFF4F38BD).withValues(alpha: 0.16),
            spreadRadius: 0,
            blurRadius: 16,
            offset: Offset(0, 6), // changes position of shadow
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          // spacing: 16,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: SvgPicture.asset(
                mood,
                width: 44,
                height: 44,
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 4,
              children: [
                SizedBox(
                  child: Text(
                    title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF111827),
                    ),
                    textAlign: TextAlign.left,
                  ),
                ),
                Row(
                  spacing: 4,
                  children: [
                    Text(
                      time,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w400,
                        color: Color(0xFF6B7280),
                      ),
                    ),
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 171),
                      child: Text(
                        "·  $text",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color: Color(0xFF6B7280),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            // icon
            SizedBox(
              width: 32,
              height: 32,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 4,
                children: [
                  Container(
                    width: 3.5,
                    height: 3.5,
                    decoration: const BoxDecoration(
                      color: Color(0xFF6B7280),
                      shape: BoxShape.circle,
                    ),
                  ),
                  Container(
                    width: 3.5,
                    height: 3.5,
                    decoration: const BoxDecoration(
                      color: Color(0xFF6B7280),
                      shape: BoxShape.circle,
                    ),
                  ),
                  Container(
                    width: 3.5,
                    height: 3.5,
                    decoration: const BoxDecoration(
                      color: Color(0xFF6B7280),
                      shape: BoxShape.circle,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

//     Container(
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(16),
//         color: Color(0xFFFFFFFF),
//         boxShadow: [
//           BoxShadow(
//             color: Color(0xFF4F38BD).withValues(alpha: 0.16),
//             spreadRadius: 0,
//             blurRadius: 16,
//             offset: Offset(0, 6), // changes position of shadow
//           ),
//         ],
//       ),
//       child: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Row(
//           crossAxisAlignment: CrossAxisAlignment.center,
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           // spacing: 16,
//           children: [
//             ClipRRect(
//               borderRadius: BorderRadius.circular(20),
//               child: SvgPicture.asset(
//                 'assets/moods/mood-excited.svg',
//                 width: 44,
//                 height: 44,
//               ),
//             ),
//             Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               spacing: 4,
//               children: [
//                 SizedBox(
//                   child: Text(
//                     'Bersemangat',
//                     style: TextStyle(
//                       fontSize: 16,
//                       fontWeight: FontWeight.w500,
//                       color: Color(0xFF111827),
//                     ),
//                     textAlign: TextAlign.left,
//                   ),
//                 ),
//                 Row(
//                   spacing: 4,
//                   children: [
//                     Text(
//                       '14:20',
//                       style: TextStyle(
//                         fontSize: 11,
//                         fontWeight: FontWeight.w400,
//                         color: Color(0xFF6B7280),
//                       ),
//                     ),
//                     ConstrainedBox(
//                       constraints: const BoxConstraints(
//                         maxWidth: 171,
//                       ),
//                       child: Text(
//                         '·  Dapat kabar baik dari klien, semangat banget!',
//                         maxLines: 1,
//                         overflow: TextOverflow.ellipsis,
//                         style: TextStyle(
//                           fontSize: 12,
//                           fontWeight: FontWeight.w400,
//                           color: Color(0xFF6B7280),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//             // icon
//             SizedBox(
//               width: 32,
//               height: 32,
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                 children: [
//                   Container(
//                     width: 3.5,
//                     height: 3.5,
//                     decoration: const BoxDecoration(
//                       color: Color(0xFF6B7280),
//                       shape: BoxShape.circle,
//                     ),
//                   ),
//                   Container(
//                     width: 3.5,
//                     height: 3.5,
//                     decoration: const BoxDecoration(
//                       color: Color(0xFF6B7280),
//                       shape: BoxShape.circle,
//                     ),
//                   ),
//                   Container(
//                     width: 3.5,
//                     height: 3.5,
//                     decoration: const BoxDecoration(
//                       color: Color(0xFF6B7280),
//                       shape: BoxShape.circle,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     ),
