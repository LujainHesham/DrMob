import '../models/doctor.dart';

class DoctorData {
  static List<Doctor> getDoctors() {
    return [
      Doctor(
        id: '1',
        name: 'Dr. Sarah Johnson',
        specialty: 'Cardiologist',
        rating: 4.8,
        reviews: 127,
        experience: '10 years',
        patients: 1500,
        image: 'assets/images/sarah_johnson.png',
        bio: 'Dr. Sarah Johnson is a highly experienced cardiologist with over 10 years of practice. She specializes in preventive cardiology and heart disease management.',
        location: 'New York Medical Center',
        price: 150.0,
      ),
      Doctor(
        id: '2',
        name: 'Dr. Michael Chen',
        specialty: 'Dermatologist',
        rating: 4.9,
        reviews: 203,
        experience: '8 years',
        patients: 2000,
        image: 'assets/images/michael_chen.png',
        bio: 'Dr. Michael Chen is a board-certified dermatologist specializing in cosmetic and medical dermatology.',
        location: 'City Skin Clinic',
        price: 120.0,
      ),
      Doctor(
        id: '3',
        name: 'Dr. Emily Davis',
        specialty: 'Pediatrician',
        rating: 4.7,
        reviews: 156,
        experience: '12 years',
        patients: 1800,
        image: 'assets/images/emily_davis.png',
        bio: 'Dr. Emily Davis is a compassionate pediatrician dedicated to providing comprehensive care for children.',
        location: 'Children\'s Health Center',
        price: 100.0,
      ),
      Doctor(
        id: '4',
        name: 'Dr. James Wilson',
        specialty: 'Orthopedic Surgeon',
        rating: 4.9,
        reviews: 189,
        experience: '15 years',
        patients: 2200,
        image: 'assets/images/james_wilson.png',
        bio: 'Dr. James Wilson is an expert orthopedic surgeon specializing in sports injuries and joint replacement.',
        location: 'Orthopedic Institute',
        price: 200.0,
      ),
      Doctor(
        id: '5',
        name: 'Dr. Lisa Anderson',
        specialty: 'Neurologist',
        rating: 4.8,
        reviews: 145,
        experience: '11 years',
        patients: 1600,
        image: 'assets/images/lisa_anderson.jpg',
        bio: 'Dr. Lisa Anderson specializes in treating neurological disorders and brain health.',
        location: 'Neuroscience Center',
        price: 180.0,
      ),
      Doctor(
        id: '6',
        name: 'Dr. Robert Martinez',
        specialty: 'General Physician',
        rating: 4.6,
        reviews: 98,
        experience: '7 years',
        patients: 1200,
        image: 'assets/images/robert_martinez.png',
        bio: 'Dr. Robert Martinez provides comprehensive primary care services for patients of all ages.',
        location: 'Community Health Clinic',
        price: 80.0,
      ),
    ];
  }

  static List<String> getSpecialties() {
    return [
      'Cardiologist',
      'Dermatologist',
      'Pediatrician',
      'Orthopedic',
      'Neurologist',
      'General',
    ];
  }
}
