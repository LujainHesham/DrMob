import 'package:flutter/material.dart';
import '../../services/doctor_data.dart';
import '../../models/doctor.dart';
import '../../widgets/doctor_card.dart';
import 'doctor_profile_screen.dart';

class DoctorsListScreen extends StatefulWidget {
  const DoctorsListScreen({super.key});

  @override
  State<DoctorsListScreen> createState() => _DoctorsListScreenState();
}

class _DoctorsListScreenState extends State<DoctorsListScreen> {
  final List<Doctor> _doctors = DoctorData.getDoctors();
  String _selectedSpecialty = 'All';

  List<Doctor> get _filteredDoctors {
    if (_selectedSpecialty == 'All') {
      return _doctors;
    }
    return _doctors.where((d) => d.specialty == _selectedSpecialty).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      appBar: AppBar(
        title: const Text(
          'Find Doctors',
          style: TextStyle(
            color: Color(0xFF1E1E1E),
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Color(0xFF1E1E1E)),
      ),
      body: Column(
        children: [
          // Search Bar
          Container(
            padding: const EdgeInsets.all(20),
            color: Colors.white,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: const Color(0xFFF5F5F5),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const TextField(
                decoration: InputDecoration(
                  hintText: 'Search doctors...',
                  border: InputBorder.none,
                  icon: Icon(Icons.search, color: Color(0xFF9E9E9E)),
                  hintStyle: TextStyle(color: Color(0xFF9E9E9E)),
                ),
              ),
            ),
          ),
          // Filter Chips
          Container(
            height: 60,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            color: Colors.white,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                _buildFilterChip('All'),
                ...DoctorData.getSpecialties().map((s) => _buildFilterChip(s)),
              ],
            ),
          ),
          const SizedBox(height: 16),
          // Doctors List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: _filteredDoctors.length,
              itemBuilder: (context, index) {
                final doctor = _filteredDoctors[index];
                return DoctorCard(
                  doctor: doctor,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => DoctorProfileScreen(doctor: doctor),
                      ),
                    );
                  },
                  onFavoriteToggle: () {
                    setState(() {
                      doctor.isFavorite = !doctor.isFavorite;
                    });
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label) {
    final isSelected = _selectedSpecialty == label;
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: FilterChip(
        label: Text(label),
        selected: isSelected,
        onSelected: (selected) {
          setState(() {
            _selectedSpecialty = label;
          });
        },
        backgroundColor: Colors.white,
        selectedColor: const Color(0xFF00C9B7),
        labelStyle: TextStyle(
          color: isSelected ? Colors.white : const Color(0xFF1E1E1E),
          fontWeight: FontWeight.w500,
        ),
        side: BorderSide(
          color: isSelected ? const Color(0xFF00C9B7) : const Color(0xFFE0E0E0),
        ),
      ),
    );
  }
}
