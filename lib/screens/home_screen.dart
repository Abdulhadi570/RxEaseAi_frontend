import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/auth_service.dart';
import '../widgets/custom_app_bar.dart';
import '../widgets/action_card.dart';
import '../widgets/activity_item.dart';
import 'search_screen.dart';
import 'scan_screen.dart';
import 'history_screen.dart';
import 'reminders_screen.dart';
import 'profile_screen.dart';
import 'login_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  int selectedNavIndex = 0;
  late AnimationController _fabController;

  @override
  void initState() {
    super.initState();
    _fabController = AnimationController(
      duration: const Duration(milliseconds: 3000),
      vsync: this,
    );
    _fabController.repeat(reverse: true);
  }

  @override
  void dispose() {
    _fabController.dispose();
    super.dispose();
  }

  void openCamera() {
    _fabController.forward().then((_) => _fabController.reverse());
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Opening camera for prescription scan...'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        profileButton: Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
                         gradient: const LinearGradient(
               begin: Alignment.topLeft,
               end: Alignment.bottomRight,
               colors: [Color(0xFF800000), Color(0xFF8B0000)],
             ),
            borderRadius: BorderRadius.circular(12),
            boxShadow: const [
              BoxShadow(
                                 color: Color(0x66800000),
                blurRadius: 20,
                offset: Offset(0, 8),
              ),
            ],
          ),
          child: const Center(
            child: Text(
              'AH',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
        onSearch: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const SearchScreen()),
          );
        },
      ),
      drawer: _buildSideDrawer(),
      body: Stack(
        children: [
          Container(
                         decoration: const BoxDecoration(
               gradient: LinearGradient(
                 begin: Alignment.topLeft,
                 end: Alignment.bottomRight,
                 colors: [
                   Color(0xFF800000),
                   Color(0xFF8B0000),
                   Color(0xFFDC143C),
                 ],
                 stops: [0.0, 0.5, 1.0],
               ),
             ),
            child: SafeArea(
              child: Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        children: [
                          // Quick Actions
                          GridView.count(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            crossAxisCount: 2,
                            crossAxisSpacing: 16,
                            mainAxisSpacing: 16,
                            childAspectRatio: 1.2,
                            children: [
                                                             ActionCard(
                                 icon: '📸',
                                 title: 'Scan Prescription',
                                 subtitle: 'AI-powered handwriting recognition',
                                 color: const Color(0xFF800000),
                                 onTap: () {
                                   Navigator.push(
                                     context,
                                     MaterialPageRoute(builder: (_) => const ScanScreen()),
                                   );
                                 },
                               ),
                               ActionCard(
                                 icon: '🔍',
                                 title: 'Medicine Search',
                                 subtitle: 'Find alternatives & prices',
                                 color: const Color(0xFF8B0000),
                                 onTap: () {
                                   Navigator.push(
                                     context,
                                     MaterialPageRoute(builder: (_) => const SearchScreen()),
                                   );
                                 },
                               ),
                               ActionCard(
                                 icon: '📊',
                                 title: 'Medical History',
                                 subtitle: 'Track your prescriptions',
                                 color: const Color(0xFFDC143C),
                                 onTap: () {
                                   Navigator.push(
                                     context,
                                     MaterialPageRoute(builder: (_) => const HistoryScreen()),
                                   );
                                 },
                               ),
                               ActionCard(
                                 icon: '⏰',
                                 title: 'Set Reminders',
                                 subtitle: 'Never miss a dose',
                                 color: const Color(0xFFB22222),
                                 onTap: () {
                                   Navigator.push(
                                     context,
                                     MaterialPageRoute(builder: (_) => const RemindersScreen()),
                                   );
                                 },
                               ),
                            ],
                          ),
                          const SizedBox(height: 28),
                          // Recent Activity
                          Column(
                            children: [
                                                             ActivityItem(
                                 icon: '📋',
                                 title: 'Prescription Scanned - Panadol 500mg',
                                 time: '2 hours ago • Dr. Ahmad Khan',
                                 color: const Color(0xFF800000),
                                 onTap: () {
                                   Navigator.push(
                                     context,
                                     MaterialPageRoute(builder: (_) => const ScanScreen()),
                                   );
                                 },
                               ),
                               const SizedBox(height: 12),
                               ActivityItem(
                                 icon: '💊',
                                 title: 'Medicine Reminder Set',
                                 time: '4 hours ago • Augmentin 625mg',
                                 color: const Color(0xFF8B0000),
                                 onTap: () {
                                   Navigator.push(
                                     context,
                                     MaterialPageRoute(builder: (_) => const RemindersScreen()),
                                   );
                                 },
                               ),
                               const SizedBox(height: 12),
                               ActivityItem(
                                 icon: '📊',
                                 title: 'Weekly Report Generated',
                                 time: '1 day ago • 95% adherence rate',
                                 color: const Color(0xFFDC143C),
                                 onTap: () {
                                   Navigator.push(
                                     context,
                                     MaterialPageRoute(builder: (_) => const HistoryScreen()),
                                   );
                                 },
                               ),
                               const SizedBox(height: 12),
                               ActivityItem(
                                 icon: '🔄',
                                 title: 'Prescription Shared',
                                 time: '2 days ago • Shared with Dr. Sara',
                                 color: const Color(0xFFB22222),
                                 onTap: () {
                                   Navigator.push(
                                     context,
                                     MaterialPageRoute(builder: (_) => const HistoryScreen()),
                                   );
                                 },
                               ),
                            ],
                          ),
                          const SizedBox(height: 100),
                        ],
                      ),
                    ),
                  ),
                  _buildBottomNavigationBar(),
                ],
              ),
            ),
          ),
          // Floating Action Button
          Positioned(
            bottom: 100,
            right: 30,
            child: AnimatedBuilder(
              animation: _fabController,
              builder: (context, child) {
                return Transform.translate(
                  offset: Offset(0, -8 * _fabController.value),
                  child: GestureDetector(
                    onTap: openCamera,
                    child: Container(
                      width: 60,
                      height: 60,
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [Color(0xFF800000), Color(0xFF8B0000)],
                        ),
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Color(0x66800000),
                            blurRadius: 32,
                            offset: Offset(0, 8),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.camera_alt,
                        color: Colors.white,
                        size: 24,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNavigationBar() {
    return Container(
      height: 60,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.95),
        border: Border(
          top: BorderSide(
            color: Colors.black.withOpacity(0.06),
            width: 1,
          ),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          IconButton(
                         icon: Icon(Icons.home, color: selectedNavIndex == 0 ? const Color(0xFF800000) : Colors.grey),
            onPressed: () {
              // Already on home screen, no navigation needed
            },
          ),
          IconButton(
                         icon: Icon(Icons.camera_alt, color: selectedNavIndex == 1 ? const Color(0xFF800000) : Colors.grey),
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const ScanScreen()),
              );
            },
          ),
          IconButton(
                         icon: Icon(Icons.history, color: selectedNavIndex == 2 ? const Color(0xFF800000) : Colors.grey),
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const HistoryScreen()),
              );
            },
          ),
          IconButton(
                         icon: Icon(Icons.person, color: selectedNavIndex == 3 ? const Color(0xFF800000) : Colors.grey),
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const ProfileScreen()),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSideDrawer() {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const UserAccountsDrawerHeader(
            accountName: Text('Ahmed Hassan'),
            accountEmail: Text('ahmed.hassan@gmail.com'),
            currentAccountPicture: CircleAvatar(
              backgroundColor: Colors.white,
              child: Text('AH', style: TextStyle(fontSize: 24, color: Color(0xFF800000))),
            ),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF800000), Color(0xFF8B0000)],
              ),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.home),
            title: const Text('Home'),
            onTap: () {
              setState(() {
                selectedNavIndex = 0;
              });
              Navigator.pop(context);
            },
          ),
          ListTile(
            leading: const Icon(Icons.camera_alt),
            title: const Text('Scan'),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ScanScreen()),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.history),
            title: const Text('History'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const HistoryScreen()),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.person),
            title: const Text('Profile'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const ProfileScreen()),
              );
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.logout),
            title: const Text('Logout'),
            onTap: () {
              // Show confirmation dialog
              showDialog(
                context: context,
                builder: (BuildContext context) {
                  return AlertDialog(
                    title: const Text('Logout'),
                    content: const Text('Are you sure you want to logout?'),
                    actions: [
                      TextButton(
                        onPressed: () {
                          Navigator.of(context).pop(); // Close dialog
                        },
                        child: const Text('Cancel'),
                      ),
                                             TextButton(
                         onPressed: () async {
                           Navigator.of(context).pop(); // Close dialog
                           final authService = Provider.of<AuthService>(context, listen: false);
                           await authService.signOut();
                           if (mounted) {
                             Navigator.pushReplacement(
                               context,
                               MaterialPageRoute(builder: (_) => const LoginScreen()),
                             );
                           }
                         },
                         child: const Text('Logout'),
                       ),
                    ],
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }
}
