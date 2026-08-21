import 'package:flutter/material.dart';

// ==================== صفحة النتيجة ====================

class ResultPage extends StatelessWidget {
  final String name;
  final int age;
  final String gender;
  final int height;
  final int weight;
  final double bmi;

  const ResultPage({
    super.key,
    required this.name,
    required this.age,
    required this.gender,
    required this.height,
    required this.weight,
    required this.bmi,
  });

  // تحديد تصنيف BMI.
  String get bmiStatus {
    if (bmi < 18.5) {
      return 'Under Weight';
    }

    if (bmi < 25) {
      return 'Normal Weight';
    }

    if (bmi < 30) {
      return 'Over Weight';
    }

    return 'Obesity';
  }

  // الجملة الموجودة أسفل التصنيف.
  String get bmiMessage {
    if (bmi < 18.5) {
      return 'Your BMI is less than 18.5.';
    }

    if (bmi < 25) {
      return 'Your BMI is between 18.5 and 24.9.';
    }

    if (bmi < 30) {
      return 'Your BMI is between 25 and 29.9.';
    }

    return 'Your BMI is 30 or more.';
  }

  // نصيحة حسب النتيجة.
  String get advice {
    if (bmi < 18.5) {
      return 'You are below the normal weight range. '
          'Try to eat balanced meals that contain enough '
          'protein, carbohydrates and healthy fats.';
    }

    if (bmi < 25) {
      return 'Your weight is in the normal range. '
          'Continue eating balanced food, drinking enough '
          'water and exercising regularly.';
    }

    if (bmi < 30) {
      return 'Your weight is above the normal range. '
          'Regular exercise and balanced meals may help '
          'you reach a healthier weight.';
    }

    return 'Your BMI is in the obesity range. '
        'Consider speaking with a healthcare professional '
        'for advice suitable for your health.';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            22,
            35,
            22,
            30,
          ),

          child: Column(
            children: [
              // البطاقة البنفسجية العلوية.
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),

                decoration: BoxDecoration(
                  color: const Color(0xFF7B74D1),

                  borderRadius: BorderRadius.circular(24),
                ),

                child: Row(
                  children: [
                    // بيانات الشخص في الجهة اليسرى.
                    Expanded(
                      flex: 3,

                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,

                        children: [
                          Text(
                            name,

                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 25,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1.5,
                            ),
                          ),

                          const SizedBox(height: 10),

                          Text(
                            'A $age years old '
                            '${gender.toLowerCase()}.',

                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                            ),
                          ),

                          const SizedBox(height: 30),

                          Center(
                            child: Text(
                              bmi.toStringAsFixed(1),

                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 48,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),

                          const Center(
                            child: Text(
                              'BMI Calc',

                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                              ),
                            ),
                          ),

                          const SizedBox(height: 28),

                          Row(
                            mainAxisAlignment:
                                MainAxisAlignment.center,

                            children: [
                              ResultItem(
                                value: '$height cm',
                                title: 'Height',
                              ),

                              Container(
                                height: 60,
                                width: 1,

                                margin:
                                    const EdgeInsets.symmetric(
                                  horizontal: 14,
                                ),

                                color: Colors.white70,
                              ),

                              ResultItem(
                                value: '$weight kg',
                                title: 'Weight',
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(width: 8),

                    // صورة الراجل البنفسجي.
                    Expanded(
                      flex: 2,

                      child: Image.asset(
                        // إنت هتضيف الصورة هنا.
                        'assets/images/body.png',

                        height: 270,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // البطاقة الخضراء.
              Container(
                width: double.infinity,

                padding: const EdgeInsets.all(22),

                decoration: BoxDecoration(
                  color: const Color(0xFF005B38),

                  borderRadius: BorderRadius.circular(24),
                ),

                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,

                  children: [
                    Text(
                      bmiStatus,

                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.5,
                      ),
                    ),

                    const SizedBox(height: 12),

                    Text(
                      bmiMessage,

                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 17,
                      ),
                    ),

                    const SizedBox(height: 20),

                    Text(
                      advice,

                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 17,
                        height: 1.55,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 28),

              // زر الحساب مرة أخرى.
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
                    // الرجوع إلى صفحة الفورم.
                    Navigator.pop(context);
                  },

                  child: const Text(
                    'Calculate BMI Again',

                    style: TextStyle(
                      fontSize: 18,
                      letterSpacing: 1.5,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Widget لعرض الطول والوزن.
class ResultItem extends StatelessWidget {
  final String value;
  final String title;

  const ResultItem({
    super.key,
    required this.value,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,

          style: const TextStyle(
            color: Colors.white,
            fontSize: 17,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 5),

        Text(
          title,

          style: const TextStyle(
            color: Colors.white,
            fontSize: 15,
          ),
        ),
      ],
    );
  }
}