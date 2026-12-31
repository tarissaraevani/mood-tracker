import 'package:material_ui/material_ui.dart';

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

            Expanded(
              child: ListView(
                padding: EdgeInsets.only(bottom: 32),
                children: [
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
                      MoodCard(mood: 'assets/moods/mood-happy.svg', title: 'Senang', time: '08:30', text: 'Meditasi pagi terasa menenangkan'),
                      SizedBox(height: 32)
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
                      MoodCard(mood: 'assets/moods/mood-anxious.svg', title: 'Cemas', time: '09:00', text: 'Deadline bikin deg-degan'),
                      SizedBox(height: 32)
                    ]
                  )
                  ]
                )              
                ],
              ),
            ),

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