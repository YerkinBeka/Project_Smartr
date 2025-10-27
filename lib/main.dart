import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Smartr',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const ProfilePage(),
    );
  }
}


class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  void _showMoreInfo(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('More Information'),
          content: const Text(
            'Here is more text about the person. '
            'They love Flutter, Dart, and building cool projects!',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 11, 128, 77),
      
      
      
      body: DefaultTextStyle(
        style: const TextStyle(color: Colors.white, fontSize: 16),
        child:Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Фото профиля
              const Text(
                'Smartr\n',
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
              ),
              const CircleAvatar(
                radius: 130,
                backgroundImage: NetworkImage(
                  'https://cdn-icons-png.flaticon.com/512/219/219983.png',
                ),
              ),
              const SizedBox(height: 20),

              // Три текста
              const Text(
                'Fresh look, same login.\n',
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.account_circle, color: Colors.white, size: 24),
                  SizedBox(width: 8),
                  Text(
                    'SmartRecruiters        \ncondidate portal\nis now Smart.\n',
                    style: TextStyle(fontSize: 16),
                  ),
                ],
              ),
              
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.lock_open, color: Colors.white, size: 24),
                  SizedBox(width: 8),
                  Text(
                    'Enter the same login\ninfo used for your\nSmartProfile\n',
                    style: TextStyle(fontSize: 16),
                  ),
                ],
              ),

              // 3️ Третий текст с иконкой
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.save, color: Colors.white, size: 24),
                  SizedBox(width: 8),
                  Text(
                    'If login details were\nsaved, you may\nneed to re-save.\n',
                    style: TextStyle(fontSize: 16),
                  ),
                ],
              ),
              const SizedBox(height: 10),

              // Кнопка "More"
              TextButton(
                onPressed: () => _showMoreInfo(context),
                child: const Text(
                  'Why Smart? Read here',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),

              const SizedBox(height: 0),

              // Кнопка "Start"
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 208, 215, 208),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 80, vertical: 15),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const NextPage()),
                  );
                },
                child: const Text('GET STARTED', style: TextStyle(fontSize: 18)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


class NextPage extends StatelessWidget {
  const NextPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFAED9C3),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Верхняя панель с аватаром и иконкой
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: (){
                        Navigator.pop(context);
                      },
                      child: const CircleAvatar(
                        radius: 22,
                        backgroundImage: NetworkImage(
                          'https://cdn-icons-png.flaticon.com/512/219/219983.png',
                        ),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.notifications_none, size: 28),
                      onPressed: () {},
                    ),
                  ],
                ),

                const SizedBox(height: 10),
                const Text(
                  'DESIGNER',
                  style: TextStyle(
                    fontSize: 14,
                    letterSpacing: 1.5,
                    color: Colors.black54,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),
                const JobCard(
                    title: 'Junior UX Designer',
                    company: 'Canva',
                    salary: '\$40–60k/yearly',
                    status: 'none',
                  ),
                const JobCard(
                  title: 'Junior Product Designer',
                  company: 'Canva',
                  salary: '\$40–60k/yearly',
                  status: 'applied',
                ),
                const JobCard(
                  title: 'Middle Motion Designer',
                  company: 'Canva',
                  salary: '\$40–60k/yearly',
                  status: 'expires',
                ),

                const SizedBox(height: 20),
                const Text(
                  'ANDROID',
                  style: TextStyle(
                    fontSize: 14,
                    letterSpacing: 1.5,
                    color: Colors.black54,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),
                const JobCard(
                  title: 'Junior Android Developer',
                  company: 'Kotlin, Java',
                  salary: '\$40–60k/yearly',
                  status: 'none',
                ),
                const JobCard(
                  title: 'Middle Android Developer',
                  company: 'Kotlin, Java',
                  salary: '\$40–60k/yearly',
                  status: 'expires',
                ),
                const JobCard(
                  title: 'Junior UX Designer',
                  company: 'Paystack',
                  salary: '\$40–60k/yearly',
                  status: 'none',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class JobCard extends StatelessWidget {
  final String title;
  final String company;
  final String salary;
  final String status;

  const JobCard({
    super.key,
    required this.title,
    required this.company,
    required this.salary,
    this.status = 'none',
  });

  Color _getStatusColor() {
    switch (status) {
      case 'applied':
        return const Color(0xFF4CAF50); // зелёный
      case 'expires':
        return const Color(0xFFFFC107); // жёлтый
      default:
        return Colors.transparent;
    }
  }

  String _getStatusText() {
    switch (status) {
      case 'applied':
        return 'Applied';
      case 'expires':
        return 'Expires Soon';
      default:
        return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // 👉 переход на страницу деталей
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => JobDetailPage(
              title: title,
              company: company,
              salary: salary,
            ),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            const CircleAvatar(
              radius: 26,
              backgroundColor: Colors.white,
              backgroundImage: NetworkImage(
                'data:image/jpeg;base64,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',
              ),
            ),
            const SizedBox(width: 12),

            // Информация
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: const TextStyle(
                          fontSize: 16, fontWeight: FontWeight.bold)),
                  Text(company),
                  const SizedBox(height: 4),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xFFDDEFE5),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Text(
                      'Paystack',
                      style: TextStyle(fontSize: 12, color: Colors.black87),
                    ),
                  ),
                ],
              ),
            ),

            // Зарплата и статус
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                if (status != 'none')
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: _getStatusColor(),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      _getStatusText(),
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                const SizedBox(height: 8),
                Text(salary, style: const TextStyle(fontSize: 12)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}



class JobDetailPage extends StatelessWidget {
  final String title;
  final String company;
  final String salary;

  const JobDetailPage({
    super.key,
    required this.title,
    required this.company,
    required this.salary,
  });
  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite_border, color: Colors.black),
            onPressed: () {
              _showFavoriteAlert(context);
            },
          ),
          const SizedBox(width: 20),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Верхний блок с логотипом
            Row(
              children: [
                const CircleAvatar(
                  radius: 28,
                  backgroundImage: NetworkImage(
                    'data:image/jpeg;base64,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',
                  ),
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'Junior UX Designer',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text('Canva', style: TextStyle(color: Colors.grey)),
                    Text('Posted on 3 March',
                        style: TextStyle(color: Colors.grey, fontSize: 12)),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Информация о работе
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  infoRow('Apply Before', '03 June, 2022'),
                  infoRow('Job Nature', 'Full-time'),
                  infoRow('Salary Range', '40k - 60k/yearly'),
                  infoRow('Job Location', 'Work from anywhere'),
                ],
              ),
            ),

            const SizedBox(height: 24),

            const Text(
              'Job Description',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            const SizedBox(height: 8),
            const Text(
              "Can you bring creative human-centered ideas to life and make great things happen beyond what meets the eye?\nWe believe in teamwork, fun, complex projects, diverse perspectives, and simple solutions.",
              style: TextStyle(height: 1.4),
            ),

            const SizedBox(height: 16),
            GestureDetector(
              onTap: () {
                _showMoreInfo(context);
              },
              child: Text(
                "See more",
                style: TextStyle(
                  color: Colors.green[700],
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 24),

            const Text(
              'Roles and Responsibilities',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            const SizedBox(height: 8),
            const Text(
              "• Drive the design process with cross-functional partners and design leads.\n"
              "• Design new experiences and patterns in a complex ecosystem.\n"
              "• Partner with UX Research and Content Strategists through the design process.\n"
              "• Work closely with Product and Engineering to ensure consistency.",
              style: TextStyle(height: 1.4),
            ),
          ],
        ),
      ),
    );
  }

  // Маленький виджет для блока информации
  Widget infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label.toUpperCase(),
              style: const TextStyle(color: Colors.grey, fontSize: 12)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }
  void _showFavoriteAlert(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text(
            'Favorites',
            style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
          ),
          content: const Text('This job has been added to your favorites!'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text(
                'OK',
                style: TextStyle(color: Colors.green),
              ),
            ),
          ],
        );
      },
    );
  }


  void _showMoreInfo(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('More Information'),
          content: const Text(
            "We’re looking for a UX Designer who can translate complex ideas into elegant, intuitive interfaces. "
            "Your work will impact millions of users across the world. "
            "Join our passionate team and make a real difference in how people experience digital design tools.",
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }
  
}

