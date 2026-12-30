import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:mood_tracker/pages/editmood.dart';
import 'package:mood_tracker/models/moodcard.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.fromLTRB(24, 64, 24, 24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          spacing: 32,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Halo, Tarissa 👋',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF111827),
                      ),
                    ),
                    Text(
                      'Bagaimana perasaanmu hari ini?',
                      style: TextStyle(fontSize: 14, color: Color(0xFF6B7280)),
                    ),
                  ],
                ),
                Spacer(),
                const CircleAvatar(
                  radius: 24,
                  child: Text(
                    "T",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF5038BC),
                    ),
                  ),
                ),
              ],
            ),

            // Streak
            Container(
              // height: 96,
              alignment: Alignment.centerLeft,
              child: Container(
                decoration: BoxDecoration(
                  color: Color(0xFFE4DEF7),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  child: Text(
                    "🔥 5 hari berturut-turut mencatat mood",
                    style: TextStyle(color: Color(0xFF5038BC)),
                  ),
                ),
              ),
            ),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              spacing: 8,
              children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                spacing: 8,
                children: [
                  Text(
                    'Hari ini',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF111827),
                     ),
                   ),
                  MoodCard(mood: 'assets/moods/mood-excited.svg', title: 'Bersemangat', time: '14:20', text: 'Dapat kabar baik dari klien, semangat banget!'),
                  MoodCard(mood: 'assets/moods/mood-calm.svg', title: 'Tenang', time: '11:00', text: 'Meditasi pagi terasa menenangkan'),
                  MoodCard(mood: 'assets/moods/mood-happy.svg', title: 'Senang', time: '08:30', text: 'Meditasi pagi terasa menenangkan')
                ]
              )
              ]
            ),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              spacing: 8,
              children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                spacing: 8,
                children: [
                  Text(
                    'Kemarin',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF111827),
                     ),
                   ),
                  MoodCard(mood: 'assets/moods/mood-sad.svg', title: 'Sedih', time: '20:15', text: 'Kangen rumah tiba-tiba'),
                  MoodCard(mood: 'assets/moods/mood-anxious.svg', title: 'Cemas', time: '09:00', text: 'Deadline bikin deg-degan')
                ]
              )
              ]
            ),

            Spacer(),

            Align(
              alignment: Alignment.centerRight,
              child: FloatingActionButton(
                backgroundColor: Color(0xFF5038BC),
                shape: const CircleBorder(),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const EditPage()),
                  );
                },
                child: const Icon(Icons.add_rounded, color: Color(0xFFE4DEF7)),
                // child: SvgPicture.asset('assets/Icon/Plus.svg'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

            // //  hari ini
            // Column(
            //   crossAxisAlignment: CrossAxisAlignment.start,
            //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //   spacing: 8,
            //   children: [
            //     Text(
            //       'Hari ini',
            //       style: TextStyle(
            //         fontSize: 15,
            //         fontWeight: FontWeight.w600,
            //         color: Color(0xFF111827),
            //       ),
            //     ),
            //     // card terbaru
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

            //     // card sblmnya (1)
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
            //                 'assets/moods/mood-calm.svg',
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
            //                     'Tenang',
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
            //                       '11:00',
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
            //                         '·  Meditasi pagi terasa menenangkan',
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

            //     // card sblmnya (2)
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
            //                 'assets/moods/mood-happy.svg',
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
            //                     'Senang',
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
            //                       '08:30',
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
            //                         '·  Pagi yang cerah dan menyenangkan',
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
            //   ],
            // ),

            // // kemaren
            // Column(
            //   crossAxisAlignment: CrossAxisAlignment.start,
            //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //   spacing: 8,
            //   children: [
            //     Text(
            //       'Kemarin',
            //       style: TextStyle(
            //         fontSize: 15,
            //         fontWeight: FontWeight.w600,
            //         color: Color(0xFF111827),
            //       ),
            //     ),
            //     // card terbaru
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
            //                 'assets/moods/mood-sad.svg',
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
            //                     'Sedih',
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
            //                       '20:15',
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
            //                         '·  Kangen rumah tiba-tiba',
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

            //     // card sblmnya (1)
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
            //                 'assets/moods/mood-anxious.svg',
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
            //                     'Cemas',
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
            //                       '09:00',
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
            //                         '·  Deadline bikin deg-degan',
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
            //   ],
            // ),
