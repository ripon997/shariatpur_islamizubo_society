import 'package:flutter/material.dart';

class BloodDonationPage extends StatelessWidget {
  const BloodDonationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('রক্তদান সেবা'),
        backgroundColor: const Color(0xFF009051), // Primary Green
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Top Image
            SizedBox(
              width: double.infinity,
              height: 250,
              child: Image.network(
                'https://shariatpurislamizubosociety.xyz/bloodBanner/1741922007.jpg',
                fit: BoxFit.cover,
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                children: [
                  // 2. Green Banner "Apni Janen Ki?"
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFF325E54), // Dark Green
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Column(
                      children: [
                        const Text(
                          'আপনি জানেন কি?',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'রক্ত কৃত্রিমভাবে তৈরী করা যায় না, শুধুমাত্র একজন মানুষই পারে আরেকজন মানুষকে বাঁচাতে। কিন্তু দুঃখের ব্যাপার, প্রতিবছর বহুসংখ্যক মানুষ মারা যাচ্ছে জরুরি মুহুর্তে প্রয়োজনীয় রক্তের অভাবে। বাংলাদেশে প্রতি বছর প্রায় ৫ লাখ ব্যাগ রক্তের প্রয়োজন। অথচ জনবহুল এই দেশে এখনো মানুষ মারা যাচ্ছে রক্তের অভাবে।',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.9),
                            fontSize: 14,
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 30),

                  // 3. Info Columns (Why & Who)
                  LayoutBuilder(builder: (context, constraints) {
                    bool isSmall = constraints.maxWidth < 800;
                    return isSmall
                        ? const Column(
                      children: [
                        _DonationInfoColumn(
                          title: 'কেন রক্তদান করবেন?',
                          items: [
                            'প্রথম এবং প্রধান কারণ, আপনার দানকৃত রক্ত একজন মানুষের জীবন বাঁচাবে।',
                            'হয়তো একদিন আপনার নিজের প্রয়োজনে/বিপদে অন্য কেউ এগিয়ে আসবে।',
                            'নিয়মিত রক্তদানে হৃদরোগ ও হার্ট অ্যাটাকের ঝুঁকি কমে।',
                            'বিনামূল্যে শরীরে বড় কোনো রোগ আছে কিনা জানা যায় (হেপাটাইটিস, এইডস ইত্যাদি)।',
                            'দেহের রোগ প্রতিরোধ ক্ষমতা অনেকগুণ বেড়ে যায়।',
                            'রক্তদান একটি মহৎ কাজ যা মানসিক প্রশান্তি দেয়।',
                          ],
                        ),
                        SizedBox(height: 30),
                        _DonationInfoColumn(
                          title: 'কারা রক্তদান করতে পারবেন?',
                          items: [
                            '১৮ বছর থেকে ৬০ বছরের যেকোনো সুস্থদেহের মানুষ রক্ত দান করতে পারবেন।',
                            'শারীরিক এবং মানসিকভাবে সুস্থ নিরোগ ব্যক্তি।',
                            'আপনার ওজন অবশ্যই ৫০ কিলোগ্রাম কিংবা তার বেশি হতে হবে।',
                            'পুরুষদের ক্ষেত্রে ৩ মাস এবং মহিলাদের ক্ষেত্রে ৪ মাস অন্তর অন্তর রক্ত দান করা যায়।',
                            'রক্তে হিমোগ্লোবিনের পরিমাণ, রক্তচাপ ও শরীরের তাপমাত্রা স্বাভাবিক থাকতে হবে।',
                            'শ্বাস-প্রশ্বাসজনিত রোগ (যেমন এজমা) থাকলে রক্ত দেয়া যাবে না।',
                            'রক্তবাহিত জটিল রোগ (ম্যালেরিয়া, সিফিলিস, হেপাটাইটিস, এইডস) থাকলে দেয়া যাবে না।',
                          ],
                        ),
                      ],
                    )
                        : Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Expanded(
                          child: _DonationInfoColumn(
                            title: 'কেন রক্তদান করবেন?',
                            items: [
                              'প্রথম এবং প্রধান কারণ, আপনার দানকৃত রক্ত একজন মানুষের জীবন বাঁচাবে।',
                              'হয়তো একদিন আপনার নিজের প্রয়োজনে/বিপদে অন্য কেউ এগিয়ে আসবে।',
                              'নিয়মিত রক্তদানে হৃদরোগ ও হার্ট অ্যাটাকের ঝুঁকি কমে।',
                              'বিনামূল্যে শরীরে বড় কোনো রোগ আছে কিনা জানা যায় (হেপাটাইটিস, এইডস ইত্যাদি)।',
                              'দেহের রোগ প্রতিরোধ ক্ষমতা অনেকগুণ বেড়ে যায়।',
                              'রক্তদান একটি মহৎ কাজ যা মানসিক প্রশান্তি দেয়।',
                            ],
                          ),
                        ),
                        const SizedBox(width: 40),
                        // Divider Line
                        Container(
                          width: 1,
                          height: 300,
                          color: Colors.grey.shade300,
                        ),
                        const SizedBox(width: 40),
                        const Expanded(
                          child: _DonationInfoColumn(
                            title: 'কারা রক্তদান করতে পারবেন?',
                            items: [
                              '১৮ বছর থেকে ৬০ বছরের যেকোনো সুস্থদেহের মানুষ রক্ত দান করতে পারবেন।',
                              'শারীরিক এবং মানসিকভাবে সুস্থ নিরোগ ব্যক্তি।',
                              'আপনার ওজন অবশ্যই ৫০ কিলোগ্রাম কিংবা তার বেশি হতে হবে।',
                              'পুরুষদের ক্ষেত্রে ৩ মাস এবং মহিলাদের ক্ষেত্রে ৪ মাস অন্তর অন্তর রক্ত দান করা যায়।',
                              'রক্তে হিমোগ্লোবিনের পরিমাণ, রক্তচাপ ও শরীরের তাপমাত্রা স্বাভাবিক থাকতে হবে।',
                              'শ্বাস-প্রশ্বাসজনিত রোগ (যেমন এজমা) থাকলে রক্ত দেয়া যাবে না।',
                              'রক্তবাহিত জটিল রোগ (ম্যালেরিয়া, সিফিলিস, হেপাটাইটিস, এইডস) থাকলে দেয়া যাবে না।',
                            ],
                          ),
                        ),
                      ],
                    );
                  }),
                ],
              ),
            ),

            // 4. Bottom Search Section
            Container(
              width: double.infinity,
              color: const Color(0xFFFFF0F0), // Light Pinkish bg
              padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
              child: Column(
                children: [
                  const Text(
                    'আপনার প্রয়োজনীয় রক্তের গ্রুপের দাতা এখান থেকে খুঁজুন',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFB71C1C),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Center(
                    child: Container(
                      constraints: const BoxConstraints(maxWidth: 500),
                      child: Row(
                        children: [
                          Expanded(
                            child: Container(
                              padding:
                              const EdgeInsets.symmetric(horizontal: 16),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(8),
                                border:
                                Border.all(color: Colors.grey.shade300),
                              ),
                              child: DropdownButtonHideUnderline(
                                child: DropdownButton<String>(
                                  hint: const Text('Select Blood Group'),
                                  items: <String>[
                                    'A+',
                                    'A-',
                                    'B+',
                                    'B-',
                                    'O+',
                                    'O-',
                                    'AB+',
                                    'AB-'
                                  ].map((String value) {
                                    return DropdownMenuItem<String>(
                                      value: value,
                                      child: Text(value),
                                    );
                                  }).toList(),
                                  onChanged: (_) {},
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          ElevatedButton.icon(
                            onPressed: () {},
                            icon: const Icon(Icons.search, size: 18),
                            label: const Text('Search'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFC62828),
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 24, vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}

// Helper Widget for this page
class _DonationInfoColumn extends StatelessWidget {
  final String title;
  final List<String> items;

  const _DonationInfoColumn({required this.title, required this.items});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
        ),
        const SizedBox(height: 20),
        ...items.asMap().entries.map((entry) {
          int idx = entry.key + 1;
          String text = entry.value;
          return Padding(
            padding: const EdgeInsets.only(bottom: 12.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$idx. ',
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 14),
                ),
                Expanded(
                  child: Text(
                    text,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey.shade800,
                      height: 1.4,
                    ),
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ],
    );
  }
}