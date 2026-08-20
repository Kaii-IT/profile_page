import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const ProfileScreen(),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  static const Color bgColor = Color(0xFF121212);
  static const Color cardColor = Color(0xFF1E1E1E);
  static const Color accentColor = Color(0xFFFF6F61);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        title: Text(
          'My Profile',
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: SizedBox(
          width: double.infinity,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // PROFILE PICTURE
              const CircleAvatar(
                radius: 55,
                backgroundImage: AssetImage('assets/images/profile_pic.jpg'),
              ),
              const SizedBox(height: 12),

              // FULL NAME
              Text(
                'Omar Abro',
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
              const SizedBox(height: 4),

              // NICKNAME
              Text(
                '"Omar"',
                style: GoogleFonts.poppins(
                  color: Colors.white70,
                  fontSize: 14,
                  fontStyle: FontStyle.italic,
                ),
              ),
              const SizedBox(height: 16),

              // EDIT PROFILE BUTTON
              ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        'Will add an edit profile functionality soon!',
                      ),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF00E676).withValues(alpha: 0.35),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 12,
                  ),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.edit_outlined, size: 18),
                    SizedBox(width: 8),
                    Text('Edit Profile'),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // PERSONAL INFORMATION SECTION
              _sectionCard(
                title: 'Personal Information',
                children: [
                  _infoTile(Icons.cake_outlined, 'Age', '20'),
                  _infoTile(
                    Icons.calendar_today_outlined,
                    'Birthday',
                    'September 19, 2005',
                  ),
                  _infoTile(
                    Icons.location_on_outlined,
                    'Address',
                    'Cabuyao City, Laguna',
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // HOBBIES AND MOTTO SECTION
              _sectionCard(
                title: 'Hobbies & Motto',
                children: [
                  _infoTile(
                    Icons.sports_esports_outlined,
                    'Hobby',
                    'Playing video games',
                  ),
                  _infoTile(
                    Icons.format_quote_outlined,
                    'Motto',
                    '"Find Balance in the Chaos"',
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // EDUCATION SECTION
              _sectionCard(
                title: 'Education',
                children: [
                  _infoTile(
                    Icons.school_outlined,
                    'Course/Program',
                    'BS Information Technology',
                  ),
                  _infoTile(Icons.stairs_outlined, 'Year Level', '3rd Year'),
                  _infoTile(Icons.groups_outlined, 'Section', '3IT-A'),
                ],
              ),

              const SizedBox(height: 16),

              // ACADEMIC INFORMATION SECTION
              Card(
                color: cardColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Academic Information',
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Divider(color: Colors.white24, height: 1),
                      const SizedBox(height: 12),

                      // FAVORITE SUBJECT PILLS
                      _pillLabel('Favorite Subject'),
                      const SizedBox(height: 8),
                      _pillGroup(const [
                        'Data Structures and Algorithms',
                        'Object Oriented Programming',
                      ]),

                      const SizedBox(height: 16),

                      // PROGRAMMING LANGUAGE PILLS
                      _pillLabel('Programming Language'),
                      const SizedBox(height: 8),
                      _pillGroup(const [
                        'Java',
                        'Dart',
                        'Kotlin',
                        'PHP',
                        'JavaScript',
                      ]),

                      const SizedBox(height: 16),

                      // PLAIN TEXT ROWS
                      _plainInfoRow(
                        'Technical Skill',
                        'Programming and Software Development, Database Management',
                      ),
                      const SizedBox(height: 12),
                      _plainInfoRow('Career Goal', 'Full Stack Web Developer'),
                      const SizedBox(height: 12),
                      _plainInfoRow(
                        'Academic Interest',
                        'Software Engineering, Human-Computer Interaction',
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // FOOTER SECTION
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  vertical: 16,
                  horizontal: 16,
                ),
                decoration: BoxDecoration(
                  color: cardColor,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Text(
                  'ITP107 Midterm Laboratory Activity 2',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    color: Colors.white54,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // CARD WRAPPER USED BY PERSONAL INFO, HOBBIES, EDUCATION
  Widget _sectionCard({required String title, required List<Widget> children}) {
    return Card(
      color: cardColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
              child: Text(
                title,
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
            const Divider(color: Colors.white24, height: 1),
            ...children,
          ],
        ),
      ),
    );
  }

  // ICON, LABEL, AND VALUE ROW
  Widget _infoTile(IconData icon, String label, String value) {
    return ListTile(
      leading: Icon(icon, color: Colors.white70),
      title: Text(
        label,
        style: GoogleFonts.poppins(color: Colors.white54, fontSize: 12),
      ),
      subtitle: Text(
        value,
        style: GoogleFonts.poppins(color: Colors.white, fontSize: 15),
      ),
    );
  }

  // LABEL ABOVE PILL GROUPS
  Widget _pillLabel(String label) {
    return Text(
      label,
      style: GoogleFonts.poppins(color: Colors.white54, fontSize: 12),
    );
  }

  // PILL SHAPED CHIP GROUP
  Widget _pillGroup(List<String> items) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: items.map((item) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: accentColor.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: accentColor, width: 1),
          ),
          child: Text(
            item,
            style: GoogleFonts.poppins(
              color: accentColor,
              fontSize: 13,
              fontWeight: FontWeight.w500,
            ),
          ),
        );
      }).toList(),
    );
  }

  // PLAIN TEXT ROW FOR SKILL, GOAL, AND INTEREST
  Widget _plainInfoRow(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.poppins(color: Colors.white54, fontSize: 12),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: GoogleFonts.poppins(color: Colors.white, fontSize: 15),
        ),
      ],
    );
  }
}