import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = const [
    PresenceScreen(),
    PlantsScreen(),
    RegisterScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        currentIndex: _currentIndex,
        selectedItemColor: Colors.blueAccent,
        unselectedItemColor: Colors.grey,
        onTap: (index) => setState(() => _currentIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Text('1', style: TextStyle(fontSize: 18)), label: ''),
          BottomNavigationBarItem(icon: Text('2', style: TextStyle(fontSize: 18)), label: ''),
          BottomNavigationBarItem(icon: Text('3', style: TextStyle(fontSize: 18)), label: ''),
        ],
      ),
    );
  }
}

//
// ============ TELA 1 ============
//
class PresenceScreen extends StatelessWidget {
  const PresenceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "welcome back",
                style: GoogleFonts.poppins(
                    color: Colors.grey, fontSize: 14, fontWeight: FontWeight.w400),
              ),
              const SizedBox(height: 4),
              Text(
                "Muhammad Rezky Sulihin",
                style: GoogleFonts.poppins(
                    color: Colors.black, fontSize: 18, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 16),
              Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF1976D2),
                  borderRadius: BorderRadius.circular(16),
                ),
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Administrator",
                        style: GoogleFonts.poppins(
                            color: Colors.white70, fontSize: 14)),
                    const SizedBox(height: 4),
                    Text("1234567890",
                        style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold)),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _checkCard("check in", "12:16:56 PM"),
                        _checkCard("check out", "12:32:00 PM"),
                      ],
                    )
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _infoCard("Distance from office", "225.78m"),
                  _mapButton(),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                "Presence History",
                style: GoogleFonts.poppins(
                    fontSize: 16, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              Expanded(
                child: ListView(
                  children: [
                    _historyItem("8:08 PM", "8:29 PM", "Sunday, May 1, 2022"),
                    _historyItem("2:24 PM", "2:24 PM", "Saturday, Apr 30, 2022"),
                    _historyItem("11:38 AM", "11:38 AM", "Friday, Apr 29, 2022"),
                  ],
                ),
              ),
              Center(
                child: Icon(Icons.fingerprint,
                    color: Colors.blueAccent, size: 64),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _checkCard(String label, String time) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style:
                  GoogleFonts.poppins(color: Colors.white70, fontSize: 12)),
          Text(time,
              style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.bold)),
        ],
      );

  Widget _infoCard(String title, String value) => Expanded(
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.grey[200],
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title,
                  style: GoogleFonts.poppins(
                      color: Colors.black54, fontSize: 12)),
              const SizedBox(height: 4),
              Text(value,
                  style: GoogleFonts.poppins(
                      color: Colors.black,
                      fontSize: 16,
                      fontWeight: FontWeight.bold)),
            ],
          ),
        ),
      );

  Widget _mapButton() => Expanded(
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.grey[200],
            borderRadius: BorderRadius.circular(12),
          ),
          child: Center(
            child: Text("Open in maps",
                style: GoogleFonts.poppins(
                    color: Colors.blueAccent, fontWeight: FontWeight.w500)),
          ),
        ),
      );

  Widget _historyItem(String inTime, String outTime, String date) => Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.grey[100],
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("check in: $inTime"),
                  Text("check out: $outTime")
                ]),
            Text(date, style: GoogleFonts.poppins(fontSize: 12))
          ],
        ),
      );
}

//
// ============ TELA 2 ============
//
class PlantsScreen extends StatelessWidget {
  const PlantsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDFBFF),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Greenevening!",
                style: GoogleFonts.poppins(
                    fontSize: 26, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 24),
              Text("Don’t forget",
                  style: GoogleFonts.poppins(
                      fontSize: 16, fontWeight: FontWeight.w600)),
              const SizedBox(height: 12),
              _taskItem(Colors.lightBlue[50]!, Colors.lightBlue, "Water",
                  "Ficus Tineke"),
              _taskItem(Colors.orange[50]!, Colors.orange, "Repot",
                  "Coffee Arabica"),
              _taskItem(Colors.purple[50]!, Colors.purple, "Fertilize",
                  "Marantha"),
              const SizedBox(height: 28),
              Text("Your plants",
                  style: GoogleFonts.poppins(
                      fontSize: 18, fontWeight: FontWeight.w600)),
              const SizedBox(height: 12),
              _plantCard("Havortia", "Fertilizing in 2 weeks",
                  "Planted 8 months ago", Colors.purple[50]!),
              _plantCard("Maranta", "Watering in 1 day", "Planted 2 years ago",
                  Colors.green[50]!),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.pinkAccent,
        onPressed: () {},
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  Widget _taskItem(Color bg, Color? iconColor, String title, String subtitle) =>
      Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(children: [
              Icon(Icons.water_drop, color: iconColor),
              const SizedBox(width: 10),
              Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title,
                        style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w600, fontSize: 14)),
                    Text(subtitle,
                        style: GoogleFonts.poppins(
                            color: Colors.black54, fontSize: 12)),
                  ]),
            ]),
            const Icon(Icons.check_box_outline_blank)
          ],
        ),
      );

  Widget _plantCard(
          String name, String info1, String info2, Color bgColor) =>
      Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(name,
                  style: GoogleFonts.poppins(
                      fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 6),
              Text(info1,
                  style: GoogleFonts.poppins(
                      color: Colors.purple, fontSize: 13)),
              Text(info2,
                  style: GoogleFonts.poppins(
                      color: Colors.green, fontSize: 13)),
            ]),
      );
}

//
// ============ TELA 3 ============
//
class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 28.0, vertical: 60.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text('Surya',
                  style: GoogleFonts.pacifico(
                      fontSize: 42, color: Colors.white)),
              const SizedBox(height: 50),
              Row(
                children: const [
                  Expanded(child: CustomInput(label: 'Firstname', icon: Icons.person)),
                  SizedBox(width: 10),
                  Expanded(child: CustomInput(label: 'Lastname', icon: Icons.person)),
                ],
              ),
              const SizedBox(height: 16),
              const CustomInput(label: 'Email', icon: Icons.email),
              const SizedBox(height: 16),
              const CustomInput(label: 'Password', icon: Icons.lock, obscure: true),
              const SizedBox(height: 16),
              const CustomInput(label: 'Confirm Password', icon: Icons.lock, obscure: true),
              const SizedBox(height: 28),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8))),
                  onPressed: () {},
                  child: const Text('Register',
                      style: TextStyle(color: Colors.black, fontSize: 18)),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Text("Already have an account? ",
                      style: TextStyle(color: Colors.white70)),
                  Text("Sign in",
                      style: TextStyle(
                          color: Colors.white, fontWeight: FontWeight.bold)),
                ],
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  SocialButton(icon: FontAwesomeIcons.facebookF),
                  SizedBox(width: 16),
                  SocialButton(icon: FontAwesomeIcons.instagram),
                  SizedBox(width: 16),
                  SocialButton(icon: FontAwesomeIcons.apple),
                  SizedBox(width: 16),
                  SocialButton(icon: FontAwesomeIcons.twitter),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}

class CustomInput extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool obscure;

  const CustomInput(
      {super.key, required this.label, required this.icon, this.obscure = false});

  @override
  Widget build(BuildContext context) {
    return TextField(
      obscureText: obscure,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: Colors.white70),
        hintText: label,
        hintStyle: const TextStyle(color: Colors.white54),
        filled: true,
        fillColor: const Color(0xFF1A1A1A),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}

class SocialButton extends StatelessWidget {
  final IconData icon;
  const SocialButton({super.key, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Icon(icon, color: Colors.white, size: 20),
    );
  }
}