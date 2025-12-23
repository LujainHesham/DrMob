class Doctor {
  final String id;
  final String name;
  final String specialty;
  final double rating;
  final int reviews;
  final String experience;
  final int patients;
  final String image;
  final String bio;
  final String location;
  final double price;
  bool isFavorite;

  Doctor({
    required this.id,
    required this.name,
    required this.specialty,
    required this.rating,
    required this.reviews,
    required this.experience,
    required this.patients,
    required this.image,
    required this.bio,
    required this.location,
    required this.price,
    this.isFavorite = false,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'specialty': specialty,
      'rating': rating,
      'reviews': reviews,
      'experience': experience,
      'patients': patients,
      'image': image,
      'bio': bio,
      'location': location,
      'price': price,
      'isFavorite': isFavorite,
    };
  }

  factory Doctor.fromMap(Map<String, dynamic> map) {
    return Doctor(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      specialty: map['specialty'] ?? '',
      rating: (map['rating'] ?? 0).toDouble(),
      reviews: map['reviews'] ?? 0,
      experience: map['experience'] ?? '',
      patients: map['patients'] ?? 0,
      image: map['image'] ?? '',
      bio: map['bio'] ?? '',
      location: map['location'] ?? '',
      price: (map['price'] ?? 0).toDouble(),
      isFavorite: map['isFavorite'] ?? false,
    );
  }
}
