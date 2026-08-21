import 'package:flutter/material.dart';
import 'result_page.dart';

// ==================== صفحة الفورم ====================

// StatefulWidget لأن الطول والوزن والنوع والتاريخ بيتغيروا.
class BmiFormPage extends StatefulWidget {
  const BmiFormPage({super.key});

  @override
  State<BmiFormPage> createState() {
    return _BmiFormPageState();
  }
}

class _BmiFormPageState extends State<BmiFormPage> {
  // Controller لحقل الاسم.
  final TextEditingController nameController =
      TextEditingController();

  // Controller لحقل التاريخ.
  final TextEditingController birthDateController =
      TextEditingController();

  DateTime? selectedBirthDate;

  String? selectedGender;

  int height = 170;
  int weight = 70;

  // فتح التقويم.
  Future<void> selectBirthDate() async {
    final DateTime? date = await showDatePicker(
      context: context,
      initialDate: DateTime(2000),
      firstDate: DateTime(1920),
      lastDate: DateTime.now(),
    );

    if (date != null) {
      setState(() {
        selectedBirthDate = date;

        birthDateController.text =
            '${date.day}/${date.month}/${date.year}';
      });
    }
  }

  // حساب العمر.
  int calculateAge() {
    final DateTime today = DateTime.now();

    int age = today.year - selectedBirthDate!.year;

    if (today.month < selectedBirthDate!.month ||
        (today.month == selectedBirthDate!.month &&
            today.day < selectedBirthDate!.day)) {
      age--;
    }

    return age;
  }

  // حساب BMI وفتح صفحة النتيجة.
  void calculateBmi() {
    if (nameController.text.trim().isEmpty ||
        selectedBirthDate == null ||
        selectedGender == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please complete all information'),
        ),
      );

      return;
    }

    // تحويل الطول من سنتيمتر إلى متر.
    final double heightInMeter = height / 100;

    // معادلة BMI.
    final double bmi =
        weight / (heightInMeter * heightInMeter);

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) {
          return ResultPage(
            name: nameController.text.trim(),
            age: calculateAge(),
            gender: selectedGender!,
            height: height,
            weight: weight,
            bmi: bmi,
          );
        },
      ),
    );
  }

  @override
  void dispose() {
    nameController.dispose();
    birthDateController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            24,
            20,
            24,
            30,
          ),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // عنوان BMI.
              const Center(
                child: Text(
                  'B M I',

                  style: TextStyle(
                    color: Color(0xFF00613D),
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 8,
                  ),
                ),
              ),

              const SizedBox(height: 30),

              const Text(
                'Name',
                style: TextStyle(fontSize: 17),
              ),

              const SizedBox(height: 8),

              // حقل الاسم.
              TextField(
                controller: nameController,
                decoration: inputDecoration(),
              ),

              const SizedBox(height: 22),

              const Text(
                'Birth Date',
                style: TextStyle(fontSize: 17),
              ),

              const SizedBox(height: 8),

              // حقل التاريخ.
              TextField(
                controller: birthDateController,
                readOnly: true,
                onTap: selectBirthDate,

                decoration: inputDecoration(
                  suffixIcon: const Icon(
                    Icons.calendar_month,
                  ),
                ),
              ),

              const SizedBox(height: 22),

              const Text(
                'Choose Gender',
                style: TextStyle(fontSize: 17),
              ),

              const SizedBox(height: 12),

              // الذكر والأنثى بجانب بعض.
              Row(
                children: [
                  Expanded(
                    child: GenderCard(
                      title: 'Male',

                      // صورة الذكر التي ستضيفها.
                      imagePath:
                          'assets/images/male.png',

                      isSelected:
                          selectedGender == 'Male',

                      onTap: () {
                        setState(() {
                          selectedGender = 'Male';
                        });
                      },
                    ),
                  ),

                  const SizedBox(width: 20),

                  Expanded(
                    child: GenderCard(
                      title: 'Female',

                      // صورة الأنثى التي ستضيفها.
                      imagePath:
                          'assets/images/female.png',

                      isSelected:
                          selectedGender == 'Female',

                      onTap: () {
                        setState(() {
                          selectedGender = 'Female';
                        });
                      },
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 25),

              Text(
                'Your Height (cm): $height',

                style: const TextStyle(
                  fontSize: 17,
                ),
              ),

              const SizedBox(height: 8),

              CounterBox(
                value: height,

                onMinus: () {
                  if (height > 100) {
                    setState(() {
                      height--;
                    });
                  }
                },

                onPlus: () {
                  if (height < 250) {
                    setState(() {
                      height++;
                    });
                  }
                },
              ),

              const SizedBox(height: 22),

              Text(
                'Your Weight (kg): $weight',

                style: const TextStyle(
                  fontSize: 17,
                ),
              ),

              const SizedBox(height: 8),

              CounterBox(
                value: weight,

                onMinus: () {
                  if (weight > 20) {
                    setState(() {
                      weight--;
                    });
                  }
                },

                onPlus: () {
                  if (weight < 300) {
                    setState(() {
                      weight++;
                    });
                  }
                },
              ),

              const SizedBox(height: 30),

              // زر حساب BMI.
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

                  onPressed: calculateBmi,

                  child: const Text(
                    'Calculate BMI',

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

  // شكل حقول الاسم والتاريخ.
  InputDecoration inputDecoration({
    Widget? suffixIcon,
  }) {
    return InputDecoration(
      filled: true,
      fillColor: const Color(0xFFEFEFFF),
      suffixIcon: suffixIcon,

      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),

        borderSide: const BorderSide(
          color: Color(0xFFD7D6E8),
        ),
      ),

      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),

        borderSide: const BorderSide(
          color: Color(0xFFD7D6E8),
        ),
      ),
    );
  }
}

// Widget خاصة باختيار النوع.
class GenderCard extends StatelessWidget {
  final String title;
  final String imagePath;
  final bool isSelected;
  final VoidCallback onTap;

  const GenderCard({
    super.key,
    required this.title,
    required this.imagePath,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,

      borderRadius: BorderRadius.circular(14),

      child: Column(
        children: [
          Container(
            height: 125,
            padding: const EdgeInsets.all(8),

            decoration: BoxDecoration(
              color: const Color(0xFFEFEFFF),

              borderRadius: BorderRadius.circular(14),

              border: Border.all(
                color: isSelected
                    ? const Color(0xFF514C9A)
                    : const Color(0xFFD7D6E8),

                width: isSelected ? 3 : 1,
              ),
            ),

            // صورة الذكر أو الأنثى.
            child: Image.asset(
              imagePath,
              width: double.infinity,
              fit: BoxFit.contain,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            title,
            style: const TextStyle(fontSize: 17),
          ),
        ],
      ),
    );
  }
}

// Widget خاصة بزيادة وتقليل الطول والوزن.
class CounterBox extends StatelessWidget {
  final int value;
  final VoidCallback onMinus;
  final VoidCallback onPlus;

  const CounterBox({
    super.key,
    required this.value,
    required this.onMinus,
    required this.onPlus,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 58,

      decoration: BoxDecoration(
        color: const Color(0xFFEFEFFF),

        borderRadius: BorderRadius.circular(12),

        border: Border.all(
          color: const Color(0xFFD7D6E8),
        ),
      ),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            onPressed: onMinus,

            icon: const Icon(
              Icons.remove,
              color: Color(0xFF514C9A),
              size: 30,
            ),
          ),

          Text(
            '$value',

            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          IconButton(
            onPressed: onPlus,

            icon: const Icon(
              Icons.add,
              color: Color(0xFF514C9A),
              size: 30,
            ),
          ),
        ],
      ),
    );
  }
}