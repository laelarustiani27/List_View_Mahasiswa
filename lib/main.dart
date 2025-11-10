import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'List Project Mahasiswa',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const StudentListPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class Student {
  final String name;
  final String nim;
  final String major;

  const Student({
    required this.name,
    required this.nim,
    required this.major,
  });
}

class StudentListPage extends StatelessWidget {
  const StudentListPage({super.key});

  static const List<Student> students = <Student>[
    Student(name: 'Ahmad Fauzi', nim: '12345678', major: 'Teknik Informatika'),
    Student(name: 'Budi Santoso', nim: '12345679', major: 'Sistem Informasi'),
    Student(name: 'Citra Dewi', nim: '12345680', major: 'Teknik Komputer'),
    Student(name: 'Dedi Rahman', nim: '12345681', major: 'Teknik Informatika'),
    Student(name: 'Eka Putri', nim: '12345682', major: 'Sistem Informasi'),
    Student(name: 'Fajar Nugroho', nim: '12345683', major: 'Teknik Komputer'),
    Student(name: 'Gita Sari', nim: '12345684', major: 'Teknik Informatika'),
    Student(name: 'Hendra Wijaya', nim: '12345685', major: 'Sistem Informasi'),
    Student(name: 'Indah Permata', nim: '12345686', major: 'Teknik Komputer'),
    Student(name: 'Joko Susilo', nim: '12345687', major: 'Teknik Informatika'),
  ];

  String _initials(String name) {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty) return '?';
    final first = parts.first.isNotEmpty ? parts.first[0] : '';
    final last = parts.length > 1 && parts.last.isNotEmpty ? parts.last[0] : '';
    return (first + last).toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: scheme.primaryContainer,
        title: const Text('Daftar Mahasiswa'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: ListView.separated(
            itemCount: students.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final student = students[index];
              return Card(
                elevation: 1,
                color: scheme.surface,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: BorderSide(color: scheme.outlineVariant),
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  leading: CircleAvatar(
                    radius: 24,
                    backgroundColor: scheme.primaryContainer,
                    foregroundColor: scheme.onPrimaryContainer,
                    child: Text(
                      _initials(student.name),
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                  title: Text(
                    student.name,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      children: [
                        _InfoChip(icon: Icons.badge_outlined, label: 'NIM: ${student.nim}'),
                        _InfoChip(icon: Icons.school_outlined, label: student.major),
                      ],
                    ),
                  ),
                  trailing: Icon(Icons.chevron_right_rounded, color: scheme.outline),
                  onTap: () {},
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  final IconData icon;
  final String label;

  const _InfoChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: scheme.secondaryContainer,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: scheme.onSecondaryContainer),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              color: scheme.onSecondaryContainer,
              fontSize: 12.5,
            ),
          ),
        ],
      ),
    );
  }
}
