import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../models/menu_item_model.dart';
import '../utils/routes.dart';
import '../widgets/menu_card.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _currentIndex = 0;
  UserModel? _user;

  final List<MenuItemModel> _menuItems = const [
    MenuItemModel(
      title: 'Jadwal Mengajar',
      description: 'Lihat jadwal les hari ini',
      icon: Icons.calendar_month_outlined,
      color: Colors.indigo,
    ),
    MenuItemModel(
      title: 'Daftar Siswa',
      description: 'Kelola data siswa bimbingan',
      icon: Icons.group_outlined,
      color: Colors.blue,
    ),
    MenuItemModel(
      title: 'Absensi Siswa',
      description: 'Catat kehadiran per sesi les',
      icon: Icons.check_box_outlined,
      color: Colors.green,
    ),
    MenuItemModel(
      title: 'Materi Pelajaran',
      description: 'Upload dan kelola materi ajar',
      icon: Icons.menu_book_outlined,
      color: Colors.teal,
    ),
    MenuItemModel(
      title: 'Bank Soal',
      description: 'Buat dan simpan soal latihan',
      icon: Icons.quiz_outlined,
      color: Colors.purple,
    ),
    MenuItemModel(
      title: 'Nilai & Rapor',
      description: 'Input nilai dan cetak rapor',
      icon: Icons.assessment_outlined,
      color: Colors.amber,
    ),
    MenuItemModel(
      title: 'Pembayaran',
      description: 'Cek status pembayaran les',
      icon: Icons.payments_outlined,
      color: Colors.orange,
    ),
    MenuItemModel(
      title: 'Chat Orang Tua',
      description: 'Komunikasi dengan orang tua',
      icon: Icons.chat_bubble_outline,
      color: Colors.lightBlue,
    ),
    MenuItemModel(
      title: 'Pengumuman',
      description: 'Info jadwal libur dan pengumuman',
      icon: Icons.campaign_outlined,
      color: Colors.red,
    ),
    MenuItemModel(
      title: 'Latihan Online',
      description: 'Berikan tugas latihan ke siswa',
      icon: Icons.edit_note_outlined,
      color: Colors.pink,
    ),
    MenuItemModel(
      title: 'Pengaturan Akun',
      description: 'Ubah profil dan preferensi',
      icon: Icons.settings_outlined,
      color: Colors.grey,
    ),
    MenuItemModel(
      title: 'Bantuan',
      description: 'FAQ dan hubungi admin',
      icon: Icons.help_outline,
      color: Colors.brown,
    ),
  ];

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _user ??= ModalRoute.of(context)?.settings.arguments as UserModel?;
  }

  void _handleLogout() {
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: const Text('Konfirmasi Logout'),
          content: const Text(
            'Apakah Anda yakin ingin keluar dari Undercover School?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Batal'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  Routes.login,
                  (route) => false,
                );
              },
              style: TextButton.styleFrom(foregroundColor: Colors.red),
              child: const Text('Logout'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        centerTitle: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Logout',
            onPressed: _handleLogout,
          ),
        ],
      ),
      body: _buildBody(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.indigo,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Beranda',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications_outlined),
            activeIcon: Icon(Icons.notifications),
            label: 'Notifikasi',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Profil',
          ),
        ],
      ),
    );
  }

  Widget _buildBody() {
    if (_currentIndex == 1)
      return _buildPlaceholder(
        Icons.notifications_outlined,
        'Notifikasi',
        'Belum ada notifikasi baru',
      );
    if (_currentIndex == 2)
      return _buildPlaceholder(
        Icons.person_outline,
        'Profil Pengajar',
        'Halaman profil sedang dalam pengembangan',
      );
    return _buildHomeTab();
  }

  Widget _buildHomeTab() {
    return Column(
      children: [
        Stack(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
              decoration: const BoxDecoration(
                color: Colors.indigo,
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(24),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Selamat mengajar,',
                    style: TextStyle(
                      color: Colors.white.withAlpha(179),
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _user?.name ?? 'Pengajar',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _user?.email ?? '-',
                    style: TextStyle(
                      color: Colors.white.withAlpha(153),
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              top: -40,
              right: -40,
              child: Container(
                width: 140,
                height: 140,
                decoration: BoxDecoration(
                  color: Colors.white.withAlpha(20),
                  shape: BoxShape.circle,
                ),
              ),
            ),
            Positioned(
              bottom: -20,
              left: 40,
              child: Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: Colors.white.withAlpha(15),
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
          child: Row(
            children: [
              Expanded(
                child: _statCard(
                  Colors.indigo,
                  Icons.group,
                  '24',
                  'Total Siswa',
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _statCard(
                  Colors.blue,
                  Icons.calendar_today,
                  '8',
                  'Les Hari Ini',
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _statCard(
                  Colors.orange,
                  Icons.payments_outlined,
                  '3',
                  'Belum Bayar',
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        const Padding(
          padding: EdgeInsets.fromLTRB(16, 0, 16, 8),
          child: Text(
            'Menu Pengajar',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: _menuItems.length,
            itemBuilder: (context, index) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: MenuCard(
                item: _menuItems[index],
                onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Membuka: ${_menuItems[index].title}'),
                    behavior: SnackBarBehavior.floating,
                    duration: const Duration(seconds: 2),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _statCard(Color color, IconData icon, String value, String label) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withAlpha(25),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 28),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          Text(label, style: TextStyle(fontSize: 12, color: Colors.grey[600])),
        ],
      ),
    );
  }

  Widget _buildPlaceholder(IconData icon, String title, String message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 64, color: Colors.grey[300]),
          const SizedBox(height: 16),
          Text(
            title,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            message,
            style: TextStyle(fontSize: 14, color: Colors.grey[400]),
          ),
        ],
      ),
    );
  }
}
