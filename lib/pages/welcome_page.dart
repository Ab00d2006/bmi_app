import 'package:flutter/material.dart';
import 'bmi_form_page.dart';

// ==================== صفحة الترحيب ====================

// StatelessWidget لأن مفيش قيم بتتغير في الصفحة.
class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // الجزء العلوي الذي يحتوي على صورة الخضار.
            Expanded(
              flex: 5,
              child: Padding(
                padding: const EdgeInsets.all(25),
                child: Image.asset(
                  // إنت هتضيف الصورة في المسار ده.
                  'assets/images/welcome.png',

                  width: double.infinity,
                  fit: BoxFit.contain,
                ),
              ),
            ),

            // الجزء البنفسجي الموجود أسفل الصفحة.
            Expanded(
              flex: 5,
              child: Container(
                width: double.infinity,

                padding: const EdgeInsets.fromLTRB(
                  24,
                  30,
                  24,
                  25,
                ),

                decoration: const BoxDecoration(
                  color: Color(0xFF7B74D1),

                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(28),
                    topRight: Radius.circular(28),
                  ),
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Know Your Body Better,\n'
                      'Get Your BMI Score in Less\n'
                      'Than a Minute!',

                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 25,
                        height: 1.5,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 1,
                      ),
                    ),

                    const Spacer(),

                    const Text(
                      'It takes just 30 seconds – '
                      'and your health is worth it!',

                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 15,
                        height: 1.4,
                      ),
                    ),

                    const SizedBox(height: 20),

                    const Divider(
                      color: Colors.white60,
                    ),

                    const SizedBox(height: 18),

                    // زر الانتقال إلى صفحة الفورم.
                    SizedBox(
                      width: double.infinity,
                      height: 55,

                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              const Color(0xFF514C9A),

                          foregroundColor: Colors.white,

                          shape: RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(12),
                          ),
                        ),

                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) {
                                return const BmiFormPage();
                              },
                            ),
                          );
                        },

                        child: const Text(
                          'Get Start',

                          style: TextStyle(
                            fontSize: 18,
                            letterSpacing: 2,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}