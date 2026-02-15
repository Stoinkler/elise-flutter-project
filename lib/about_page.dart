import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('About'),
        
        foregroundColor: Colors.black,
      ),
      body: Stack(
        children: [
          ListView(
            padding: const EdgeInsets.all(20),
            children: [
              const SizedBox(height: 20),
              
              Center(
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.purple[50],
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.notifications_active,
                        size: 60,
                        color: Colors.purple,
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'TalkLah!',
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.purple,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Neighbourhood Media App',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey[600],
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 40),
              












              _buildInfoCard(
                icon: Icons.info,
                title: 'About',
                subtitle: 'TalkLah! is a neighbourhood media app that connects people. We strive to make neighbourhood news and updates easily accessible, only being a click away from the information',
                color: Colors.blue,
              ),
              
              const SizedBox(height: 12),
              
              _buildInfoCard(
                icon: Icons.business,
                title: 'Made by',
                subtitle: 'Elise Industries. We really really try our best!',
                color: Colors.orange,
              ),
              
              const SizedBox(height: 12),
              
              _buildInfoCard(
                icon: Icons.email,
                title: 'Email us',
                subtitle: 'talklahyou@tly.com',
                color: Colors.red,
              ),
              
              const SizedBox(height: 12),
              
              _buildInfoCard(
                icon: Icons.code,
                title: 'Version',
                subtitle: '1.1.1.1.1.1',
                color: Colors.green,
              ),
              
              const SizedBox(height: 12),
              
              _buildInfoCard(
                icon: Icons.phone,
                title: 'Contact',
                subtitle: '+65 1234 5678',
                color: Colors.purple,
              ),
              
              const SizedBox(height: 180), 
            ],
          ),








          
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Image.asset(
              'images/backdrop.png',
              fit: BoxFit.cover,
              height: 150,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  height: 150,
                  color: Colors.purple[50],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildInfoCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        
      ),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: color),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontSize: 12,
            color: Colors.grey,
            fontWeight: FontWeight.w500,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(
            fontSize: 16,
            color: Colors.black87,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
