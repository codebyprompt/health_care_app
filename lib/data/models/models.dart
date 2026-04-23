class UserModel {
  final String id;
  final String name;
  final String phone;
  final String? email;
  final String? avatarUrl;
  final int age;
  final String gender;

  const UserModel({
    required this.id,
    required this.name,
    required this.phone,
    this.email,
    this.avatarUrl,
    this.age = 28,
    this.gender = 'Male',
  });

  factory UserModel.mock() {
    return const UserModel(
      id: '1',
      name: 'Aakash',
      phone: '9876543210',
      email: 'aakash@example.com',
      age: 28,
      gender: 'Male',
    );
  }
}

class ChatMessage {
  final String id;
  final String text;
  final bool isUser;
  final DateTime timestamp;
  final bool isDisclaimer;

  const ChatMessage({
    required this.id,
    required this.text,
    required this.isUser,
    required this.timestamp,
    this.isDisclaimer = false,
  });
}

class Doctor {
  final String id;
  final String name;
  final String specialty;
  final double rating;
  final int experience;
  final String hospital;
  final double fee;
  final String imageUrl;
  final bool isAvailable;
  final List<String> availableSlots;

  const Doctor({
    required this.id,
    required this.name,
    required this.specialty,
    required this.rating,
    required this.experience,
    required this.hospital,
    required this.fee,
    required this.imageUrl,
    this.isAvailable = true,
    required this.availableSlots,
  });
}

class HealthRecord {
  final String id;
  final String title;
  final String category;
  final DateTime date;
  final String? filePath;
  final String fileType;

  const HealthRecord({
    required this.id,
    required this.title,
    required this.category,
    required this.date,
    this.filePath,
    required this.fileType,
  });
}

class Medicine {
  final String id;
  final String name;
  final String dosage;
  final String frequency;
  final String time;
  final bool isActive;
  final String? notes;

  const Medicine({
    required this.id,
    required this.name,
    required this.dosage,
    required this.frequency,
    required this.time,
    this.isActive = true,
    this.notes,
  });

  Medicine copyWith({
    String? id,
    String? name,
    String? dosage,
    String? frequency,
    String? time,
    bool? isActive,
    String? notes,
  }) {
    return Medicine(
      id: id ?? this.id,
      name: name ?? this.name,
      dosage: dosage ?? this.dosage,
      frequency: frequency ?? this.frequency,
      time: time ?? this.time,
      isActive: isActive ?? this.isActive,
      notes: notes ?? this.notes,
    );
  }
}

class Symptom {
  final String id;
  final String name;
  final IconType iconType;
  bool isSelected;

  Symptom({
    required this.id,
    required this.name,
    this.iconType = IconType.general,
    this.isSelected = false,
  });
}

enum IconType { head, stomach, chest, throat, general, skin, joint, eye }

class SymptomResult {
  final String condition;
  final double probability;
  final String severity;
  final String recommendation;
  final List<String> possibleCauses;

  const SymptomResult({
    required this.condition,
    required this.probability,
    required this.severity,
    required this.recommendation,
    required this.possibleCauses,
  });
}
