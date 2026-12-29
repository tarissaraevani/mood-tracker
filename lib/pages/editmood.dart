import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mood_tracker/pages/home.dart';

class EditPage extends StatelessWidget {
  const EditPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            spacing: 24,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Icon(Icons.arrow_back_ios_rounded)
                  BackButton(
                    onPressed: () {
                      Navigator.pop(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const HomePage(),
                        ),
                      );
                    },
                  ),
                  Text(
                    'Tambah Mood',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF111827)
                    ),
                  ),
                  SizedBox.square(dimension: 40)
                ],
              ),

              Column(
                spacing: 32,
                children: [
                  // tanggal
                  SizedBox(
                    height: 72,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Tanggal',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFF6B7280)
                          ),
                        ),
                        Container(
                          // width: 342,
                          height: 48,
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: const Color(0xFFE5E7EB),
                              width: 1,
                            )
                          ),
                          child: const Row(
                            children: [
                              Icon(Icons.calendar_today_outlined, size: 18),
                              SizedBox(width: 8),
                              Expanded(
                                child: Text('Hari ini, 5 November 2026'),
                              ),
                              Icon(Icons.keyboard_arrow_down, size: 20),
                            ],
                          )
                        )
                      ]
                    )
                  ),

                  // bagaimana perasaanmu
                  SizedBox(
                    height: 240,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Bagaimana perasaanmu?',
                        style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFF6B7280)
                          ),
                        ),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          spacing: 12,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                // senang
                                Container(
                                  width: 106, height: 100,
                                  padding: const EdgeInsets.symmetric(vertical: 8),
                                  decoration: BoxDecoration(
                                    color: Color(0xFFFFC247),
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                      color: Color(0xFFFFC247),
                                      width: 2
                                    )
                                  ),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    spacing: 4,
                                    children: [
                                      SvgPicture.asset('assets/moods/mood-happy.svg', width: 44, height: 44),
                                      Text(
                                        'Senang',
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600,
                                          color: Color(0xFF111827)
                                        ),
                                      )
                                    ],
                                  ),
                                ),

                                // sedih
                                Container(
                                  width: 106, height: 100,
                                  padding: const EdgeInsets.symmetric(vertical: 8),
                                  decoration: BoxDecoration(
                                    color: Color(0xFFFFFFFF),
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                      color: Color(0xFFE5E7EB),
                                      width: 1
                                    )
                                  ),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    spacing: 4,
                                    children: [
                                      SvgPicture.asset('assets/moods/mood-sad.svg', width: 44, height: 44),
                                      Text(
                                        'Sedih',
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w500,
                                          color: Color(0xFF6B7280)
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                                
                                // marah
                                Container(
                                  width: 106, height: 100,
                                  padding: const EdgeInsets.symmetric(vertical: 8),
                                  decoration: BoxDecoration(
                                    color: Color(0xFFFFFFFF),
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                      color: Color(0xFFE5E7EB),
                                      width: 1
                                    )
                                  ),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    spacing: 4,
                                    children: [
                                      SvgPicture.asset('assets/moods/mood-angry.svg', width: 44, height: 44),
                                      Text(
                                        'Marah',
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w500,
                                          color: Color(0xFF6B7280)
                                        ),
                                      )
                                    ],
                                  ),
                                ),

                              ],
                            ),
                            // row 2
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                // tenang
                                Container(
                                  width: 106, height: 100,
                                  padding: const EdgeInsets.symmetric(vertical: 8),
                                  decoration: BoxDecoration(
                                    color: Color(0xFFFFFFFF),
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                      color: Color(0xFFE5E7EB),
                                      width: 1
                                    )
                                  ),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    spacing: 4,
                                    children: [
                                      SvgPicture.asset('assets/moods/mood-calm.svg', width: 44, height: 44),
                                      Text(
                                        'Tenang',
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w500,
                                          color: Color(0xFF6B7280)
                                        ),
                                      )
                                    ],
                                  ),
                                ),

                                // cemas
                                Container(
                                  width: 106, height: 100,
                                  padding: const EdgeInsets.symmetric(vertical: 8),
                                  decoration: BoxDecoration(
                                    color: Color(0xFFFFFFFF),
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                      color: Color(0xFFE5E7EB),
                                      width: 1
                                    )
                                  ),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    spacing: 4,
                                    children: [
                                      SvgPicture.asset('assets/moods/mood-anxious.svg', width: 44, height: 44),
                                      Text(
                                        'Cemas',
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w500,
                                          color: Color(0xFF6B7280)
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                                
                                // bersemangat
                                Container(
                                  width: 106, height: 100,
                                  padding: const EdgeInsets.symmetric(vertical: 8),
                                  decoration: BoxDecoration(
                                    color: Color(0xFFFFFFFF),
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                      color: Color(0xFFE5E7EB),
                                      width: 1
                                    )
                                  ),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    spacing: 4,
                                    children: [
                                      SvgPicture.asset('assets/moods/mood-excited.svg', width: 44, height: 44),
                                      Text(
                                        'Bersemangat',
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w500,
                                          color: Color(0xFF6B7280)
                                        ),
                                      )
                                    ],
                                  ),
                                ),

                              ],
                            )

                          ],
                        )
                      ],
                    )
                  ),

                  // catatan
                  SizedBox(
                    height: 118,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Catatan (opsional)',
                        style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFF6B7280)
                          ),
                        ),
                        Container(
                          height: 94,
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: const Color(0xFFE5E7EB),
                              width: 1,
                            )
                          ),
                          child: Text(
                            'Hari ini benar-benar menyenangkan! Ketemu teman lama dan ngobrol banyak hal seru.',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              color: Color(0xFF111827)
                            ),
                          )
                        )
                      ]
                    )
                  )
                ],
              ),

              Spacer(),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24.0,
                  vertical: 16.0,
                ),
                child: SizedBox(
                  width: 342,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const HomePage(),
                        ),
                      );
                    },
                    style: TextButton.styleFrom(
                      backgroundColor: Color(0xFF5038BC),
                      foregroundColor: Color(0xFFFFFFFF),
                    ),
                    child: Text('Simpan Mood'),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
  //   @override
  //   Widget build(BuildContext context) {
  //     return Scaffold(
  //       appBar: AppBar(
  //         backgroundColor: Colors.pink,
  //         toolbarHeight: 40,
  //         title: Text(
  //           "Tambah Mood",
  //           style: TextStyle(
  //             fontFamily: 'Poppins',
  //             fontSize: 18,
  //             fontWeight: FontWeight.w600,
  //             color: Color(0xFF111827)
  //           )
  //         ),
  //         centerTitle: true,
  //         automaticallyImplyLeading: false,
  //         leading: Align(
  //           alignment: Alignment.centerLeft,
  //           child: IconButton(
  //             padding: const EdgeInsets.only(left:15),
  //             constraints: const BoxConstraints(),
  //             icon: const Icon(
  //               Icons.arrow_back_ios_new_rounded,
  //               size: 16,
  //               color: Color(0xFF111827)
  //             ),
  //             onPressed: () => Navigator.pop(context)
  //           )
  //         )
  //       ),
  //       body: Padding(
  //         padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
  //       ),
  //     );
  //   }
}
