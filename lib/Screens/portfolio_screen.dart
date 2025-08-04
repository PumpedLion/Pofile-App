import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'contact_form_screen.dart';

class PortfolioScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF5F5F5),
      appBar: AppBar(
        title: Text('My Portfolio', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Color(0xFF2C3E50),
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(Icons.contact_mail),
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => ContactFormScreen()));
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header Section with Profile
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF2C3E50), Color(0xFF3498DB)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(30.0),
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 60,
                      backgroundColor: Colors.white,
                      child: CircleAvatar(
                        radius: 55,
                        backgroundImage: AssetImage('assets/profile.jpg'),
                        onBackgroundImageError: (exception, stackTrace) {
                          // Fallback to icon if image not found
                        },
                        child: Icon(Icons.person, size: 60, color: Color(0xFF2C3E50)),
                      ),
                    ),
                    SizedBox(height: 20),
                    Text(
                      "John Doe",
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      "Flutter Developer & Mobile App Specialist",
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.white70,
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                    SizedBox(height: 15),
                    Text(
                      "Passionate about creating beautiful, performant, and user-friendly mobile applications. Specialized in Flutter development with 3+ years of experience in cross-platform mobile development.",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.white70,
                        height: 1.5,
                      ),
                    ),
                    SizedBox(height: 25),
                                         Row(
                       mainAxisAlignment: MainAxisAlignment.center,
                       children: [
                         _buildSocialButton(Icons.email, "Email", () => _launchEmail(context)),
                         SizedBox(width: 15),
                         _buildSocialButton(Icons.link, "LinkedIn", () => _launchLinkedIn(context)),
                         SizedBox(width: 15),
                         _buildSocialButton(Icons.code, "GitHub", () => _launchGitHub(context)),
                       ],
                     ),
                  ],
                ),
              ),
            ),
            
            // Skills Section
            _buildSection(
              "Skills & Technologies",
              [
                _buildSkillCard("Flutter", 0.9, Color(0xFF3498DB)),
                _buildSkillCard("Dart", 0.85, Color(0xFF2C3E50)),
                _buildSkillCard("Firebase", 0.8, Color(0xFFE67E22)),
                _buildSkillCard("REST APIs", 0.85, Color(0xFF27AE60)),
                _buildSkillCard("Git", 0.8, Color(0xFF8E44AD)),
                _buildSkillCard("UI/UX Design", 0.75, Color(0xFFE74C3C)),
              ],
            ),
            
            // Experience Section
            _buildSection(
              "Work Experience",
              [
                _buildExperienceCard(
                  "Senior Flutter Developer",
                  "TechCorp Solutions",
                  "2022 - Present",
                  "• Led development of 5+ Flutter applications\n• Mentored junior developers\n• Implemented CI/CD pipelines\n• Reduced app crash rate by 40%",
                  Color(0xFF3498DB),
                ),
                _buildExperienceCard(
                  "Flutter Developer",
                  "MobileFirst Inc",
                  "2020 - 2022",
                  "• Developed 3 cross-platform mobile apps\n• Integrated payment gateways\n• Optimized app performance\n• Collaborated with design team",
                  Color(0xFF2C3E50),
                ),
                _buildExperienceCard(
                  "Junior Developer",
                  "StartUpXYZ",
                  "2019 - 2020",
                  "• Built MVP applications\n• Learned Flutter framework\n• Participated in code reviews\n• Contributed to team projects",
                  Color(0xFFE67E22),
                ),
              ],
            ),
            
            // Education Section
            _buildSection(
              "Education",
              [
                _buildEducationCard(
                  "Bachelor of Computer Science",
                  "University of Technology",
                  "2015 - 2019",
                  "GPA: 3.8/4.0",
                  Icons.school,
                  Color(0xFF27AE60),
                ),
                _buildEducationCard(
                  "Flutter Development Certification",
                  "Google Developers",
                  "2020",
                  "Advanced Flutter Concepts",
                  Icons.verified,
                  Color(0xFF8E44AD),
                ),
              ],
            ),
            
            // Projects Section
            _buildSection(
              "Featured Projects",
              [
                _buildProjectCard(
                  "E-Commerce App",
                  "A full-featured e-commerce application with payment integration, user authentication, and real-time inventory management.",
                  ["Flutter", "Firebase", "Stripe API"],
                  Icons.shopping_cart,
                  Color(0xFFE74C3C),
                ),
                _buildProjectCard(
                  "Fitness Tracker",
                  "Cross-platform fitness tracking app with workout plans, progress monitoring, and social features.",
                  ["Flutter", "SQLite", "Charts"],
                  Icons.fitness_center,
                  Color(0xFF2ECC71),
                ),
                _buildProjectCard(
                  "Weather App",
                  "Beautiful weather application with location services, 7-day forecasts, and customizable themes.",
                  ["Flutter", "OpenWeather API", "Geolocation"],
                  Icons.wb_sunny,
                  Color(0xFFF39C12),
                ),
              ],
            ),
            
            // Contact Section
            Container(
              margin: EdgeInsets.all(20),
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => ContactFormScreen()));
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF3498DB),
                  padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.email, color: Colors.white),
                    SizedBox(width: 10),
                    Text(
                      "Get In Touch",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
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

  Widget _buildSocialButton(IconData icon, String label, VoidCallback onPressed) {
    return InkWell(
      onTap: onPressed,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 15, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.2),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: Colors.white, size: 20),
            SizedBox(width: 5),
            Text(label, style: TextStyle(color: Colors.white, fontWeight: FontWeight.w500)),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(String title, List<Widget> children) {
    return Container(
      margin: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2C3E50),
            ),
          ),
          SizedBox(height: 15),
          ...children,
        ],
      ),
    );
  }

  Widget _buildSkillCard(String skill, double proficiency, Color color) {
    return Container(
      margin: EdgeInsets.only(bottom: 15),
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 5,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                skill,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2C3E50),
                ),
              ),
              Text(
                "${(proficiency * 100).toInt()}%",
                style: TextStyle(
                  fontSize: 14,
                  color: color,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          SizedBox(height: 8),
          LinearProgressIndicator(
            value: proficiency,
            backgroundColor: Colors.grey[300],
            valueColor: AlwaysStoppedAnimation<Color>(color),
            minHeight: 6,
          ),
        ],
      ),
    );
  }

  Widget _buildExperienceCard(String title, String company, String period, String description, Color color) {
    return Container(
      margin: EdgeInsets.only(bottom: 20),
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 5,
            offset: Offset(0, 2),
          ),
        ],
        border: Border(
          left: BorderSide(color: color, width: 4),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2C3E50),
            ),
          ),
          SizedBox(height: 5),
          Text(
            company,
            style: TextStyle(
              fontSize: 16,
              color: color,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 5),
          Text(
            period,
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[600],
              fontStyle: FontStyle.italic,
            ),
          ),
          SizedBox(height: 10),
          Text(
            description,
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[700],
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEducationCard(String degree, String institution, String period, String details, IconData icon, Color color) {
    return Container(
      margin: EdgeInsets.only(bottom: 15),
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 5,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: color, size: 30),
          ),
          SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  degree,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF2C3E50),
                  ),
                ),
                Text(
                  institution,
                  style: TextStyle(
                    fontSize: 14,
                    color: color,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  period,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                ),
                Text(
                  details,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[700],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProjectCard(String title, String description, List<String> technologies, IconData icon, Color color) {
    return Container(
      margin: EdgeInsets.only(bottom: 20),
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 5,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: color, size: 24),
              ),
              SizedBox(width: 15),
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF2C3E50),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 15),
          Text(
            description,
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[700],
              height: 1.4,
            ),
          ),
          SizedBox(height: 15),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: technologies.map((tech) => Container(
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Text(
                tech,
                style: TextStyle(
                  fontSize: 12,
                  color: color,
                  fontWeight: FontWeight.w500,
                ),
              ),
            )).toList(),
          ),
        ],
             ),
     );
   }

   // Method to launch email
   Future<void> _launchEmail(BuildContext context) async {
     final Uri emailUri = Uri(
       scheme: 'mailto',
       path: 'john.doe@example.com',
       query: 'subject=Portfolio Inquiry&body=Hello John, I would like to discuss...',
     );
     
     if (await canLaunchUrl(emailUri)) {
       await launchUrl(emailUri);
     } else {
       ScaffoldMessenger.of(context).showSnackBar(
         SnackBar(
           content: Text('Could not launch email app'),
           backgroundColor: Colors.red,
           duration: Duration(seconds: 2),
         ),
       );
     }
   }

   // Method to launch LinkedIn
   Future<void> _launchLinkedIn(BuildContext context) async {
     final Uri linkedInUri = Uri.parse('https://linkedin.com/in/johndoe');
     
     if (await canLaunchUrl(linkedInUri)) {
       await launchUrl(linkedInUri, mode: LaunchMode.externalApplication);
     } else {
       ScaffoldMessenger.of(context).showSnackBar(
         SnackBar(
           content: Text('Could not launch LinkedIn'),
           backgroundColor: Colors.red,
           duration: Duration(seconds: 2),
         ),
       );
     }
   }

   // Method to launch GitHub
   Future<void> _launchGitHub(BuildContext context) async {
     final Uri githubUri = Uri.parse('https://github.com/johndoe');
     
     if (await canLaunchUrl(githubUri)) {
       await launchUrl(githubUri, mode: LaunchMode.externalApplication);
     } else {
       ScaffoldMessenger.of(context).showSnackBar(
         SnackBar(
           content: Text('Could not launch GitHub'),
           backgroundColor: Colors.red,
           duration: Duration(seconds: 2),
         ),
       );
     }
   }

 }
