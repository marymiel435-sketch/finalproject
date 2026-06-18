import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../services/auth_service.dart';
import '../../models/user_model.dart';
import '../login_screen.dart';

class RiderProfileScreen extends StatefulWidget {
  const RiderProfileScreen({super.key});

  @override
  State<RiderProfileScreen> createState() => _RiderProfileScreenState();
}

class _RiderProfileScreenState extends State<RiderProfileScreen> {
  final AuthService _authService = AuthService();
  final User? _user = FirebaseAuth.instance.currentUser;

  @override
  Widget build(BuildContext context) {
    if (_user == null) return const LoginScreen();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Rider Profile"),
        backgroundColor: const Color(0xFF03A9F4),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: FutureBuilder<UserModel?>(
        future: _authService.getUserData(_user!.uid),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final userData = snapshot.data;
          final String fullName = userData != null 
              ? "${userData.firstName} ${userData.lastName}" 
              : (_user!.displayName ?? "Rider");

          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                const SizedBox(height: 20),
                Center(
                  child: Stack(
                    children: [
                      CircleAvatar(
                        radius: 60,
                        backgroundColor: const Color(0xFF03A9F4).withOpacity(0.1),
                        child: const Icon(Icons.person, size: 70, color: Color(0xFF03A9F4)),
                      ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: const BoxDecoration(color: Colors.orange, shape: BoxShape.circle),
                          child: const Icon(Icons.camera_alt, color: Colors.white, size: 20),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 25),
                Text(fullName, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                Text(userData?.role ?? "Rider", style: const TextStyle(color: Colors.grey, fontSize: 16)),
                const SizedBox(height: 30),
                _profileCard([
                  _profileItem(Icons.person_outline, "First Name", userData?.firstName ?? "N/A"),
                  _profileItem(Icons.person_outline, "Last Name", userData?.lastName ?? "N/A"),
                  _profileItem(Icons.email_outlined, "Email", userData?.email ?? _user!.email ?? "N/A"),
                  _profileItem(Icons.phone_outlined, "Phone", userData?.phone ?? "Not set"),
                ]),
                const SizedBox(height: 20),
                _profileCard([
                  _profileItem(Icons.motorcycle, "Vehicle", "Honda Click 125i"),
                  _profileItem(Icons.verified_user_outlined, "Status", "Verified Account"),
                ]),
                const SizedBox(height: 30),
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    onPressed: () => _authService.logout().then((_) => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const LoginScreen()))),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.redAccent.withOpacity(0.1),
                      foregroundColor: Colors.redAccent,
                      elevation: 0,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15), side: const BorderSide(color: Colors.redAccent)),
                    ),
                    child: const Text("Logout", style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _profileCard(List<Widget> children) {
    return Container(
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4))]),
      child: Column(children: children),
    );
  }

  Widget _profileItem(IconData icon, String label, String value) {
    return ListTile(
      leading: Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: const Color(0xFF03A9F4).withOpacity(0.05), borderRadius: BorderRadius.circular(10)), child: Icon(icon, color: const Color(0xFF001F3F), size: 20)),
      title: Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
      subtitle: Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87)),
    );
  }
}
