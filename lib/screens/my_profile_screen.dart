import 'package:flutter/material.dart';
import 'package:profile_app/screens/profile_details_screen.dart';

class MyProfileScreen extends StatelessWidget {
  const MyProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      // appBar: AppBar(title: Text('Profile App')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 24),
              const Text(
                'My Profile',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'View and manage your profile details below.',
                style: TextStyle(fontSize: 14, color: Colors.grey[600]),
              ),
              const SizedBox(height: 20),

              // Profile Card
              Stack(
                children: [
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(blurRadius: 8, offset: Offset(0, 2)),
                      ],
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // -- Dark galaxy upper section ---
                        Container(
                          width: double.infinity,
                          height: 90,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(16),
                              topRight: Radius.circular(16),
                            ),
                            image: const DecorationImage(
                              image: NetworkImage(
                                'https://images.unsplash.com/photo-1462331940025-496dfbfc7564?w=800',
                              ),
                              fit: BoxFit.cover,
                            ),
                          ),
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              gradient: LinearGradient(
                                colors: [
                                  Colors.deepPurple.withOpacity(0.7),
                                  Colors.black.withOpacity(0.5),
                                ],
                              ),
                            ),
                          ),
                        ),
                        // --- White strip at the bottom ---
                        Container(color: Colors.white, height: 60),
                      ],
                    ),
                  ),
                  // --- CircleAvatar overlapping the boundary
                  const Positioned(
                    top: 62,
                    left: 16,
                    child: CircleAvatar(
                      radius: 28,
                      backgroundImage: NetworkImage(
                        'https://static.vecteezy.com/system/resources/thumbnails/005/346/410/small/close-up-portrait-of-smiling-handsome-young-caucasian-man-face-looking-at-camera-on-isolated-light-gray-studio-background-photo.jpg',
                      ),
                    ),
                  ),
                  // --- Name at top-right of avatar (in dark section)
                  const Positioned(
                    top: 65,
                    left: 84,
                    child: Text(
                      'Jelil Ajao',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  // --- Email at bottom-right of avatar (at boundary)
                  const Positioned(
                    top: 103,
                    left: 84,
                    child: Text(
                      'Jelilajao@gmail.com',
                      style: TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                  ),
                  // --- Edit button overlapping the boundary
                  Positioned(
                    top: 66,
                    right: 12,
                    child: Container(
                      height: 45,
                      width: 45,
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        shape: BoxShape.circle,
                      ),
                      child: IconButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  const ProfileDetailsScreen(),
                            ),
                          );
                        },
                        icon: const Icon(
                          Icons.edit,
                          color: Colors.green,
                          size: 18,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Menu Items
              _buildMenuItem(
                icon: Icons.lock,
                iconBgColor: Colors.green,
                title: 'Password management',
                onTap: () {},
              ),
              _buildMenuItem(
                icon: Icons.book,
                iconBgColor: Colors.orange,
                title: 'Course management',
                onTap: () {},
              ),
              _buildMenuItem(
                icon: Icons.chat_bubble,
                iconBgColor: Colors.blue,
                title: 'FAQs',
                onTap: () {},
              ),
              _buildMenuItem(
                icon: Icons.email,
                iconBgColor: Colors.purple,
                title: 'Contact us',
                onTap: () {},
              ),
              _buildMenuItem(
                icon: Icons.help,
                iconBgColor: Colors.deepPurple,
                title: 'About us',
                onTap: () {},
              ),

              const SizedBox(height: 40),

              _buildMenuItem(
                icon: Icons.logout,
                iconBgColor: Colors.red,
                title: 'Logout',
                onTap: () {},
              ),

              const SizedBox(height: 40),

              // Logout
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMenuItem({
    required IconData icon,
    required Color iconBgColor,
    required String title,
    required VoidCallback onTap,
  }) {
    return Column(
      children: [
        ListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 4),
          leading: Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: iconBgColor.withOpacity(0.15),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: iconBgColor, size: 22),
          ),
          title: Text(
            title,
            style: TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 16,
              color: Colors.black87,
            ),
          ),
          trailing: const Icon(Icons.chevron_right, color: Colors.grey),
          onTap: onTap,
        ),
        Divider(color: Colors.grey.shade200, height: 1),
      ],
    );
  }
}
