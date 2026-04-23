import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/models.dart';
import '../../data/repositories/mock_data.dart';

// Theme provider
final themeModeProvider = StateProvider<bool>((ref) => false);

// Auth state
final isAuthenticatedProvider = StateProvider<bool>((ref) => false);
final currentUserProvider = StateProvider<UserModel?>((ref) => null);

// Chat providers
final chatMessagesProvider =
    StateNotifierProvider<ChatNotifier, List<ChatMessage>>((ref) {
  return ChatNotifier();
});

final isTypingProvider = StateProvider<bool>((ref) => false);

class ChatNotifier extends StateNotifier<List<ChatMessage>> {
  ChatNotifier()
      : super([
          ChatMessage(
            id: '0',
            text:
                'Hello! 👋 I\'m your AI Health Assistant. How can I help you today?\n\n⚠️ This is informational only. Please consult a doctor for medical advice.',
            isUser: false,
            timestamp: DateTime.now(),
            isDisclaimer: true,
          ),
        ]);

  void addMessage(ChatMessage message) {
    state = [...state, message];
  }

  void clear() {
    state = [
      ChatMessage(
        id: '0',
        text:
            'Hello! 👋 I\'m your AI Health Assistant. How can I help you today?\n\n⚠️ This is informational only. Please consult a doctor for medical advice.',
        isUser: false,
        timestamp: DateTime.now(),
        isDisclaimer: true,
      ),
    ];
  }
}

// Doctors provider
final doctorsProvider = Provider<List<Doctor>>((ref) => MockData.doctors);

final selectedDoctorProvider = Provider.family<Doctor?, String>((ref, id) {
  final doctors = ref.watch(doctorsProvider);
  try {
    return doctors.firstWhere((d) => d.id == id);
  } catch (_) {
    return null;
  }
});

// Health records
final healthRecordsProvider =
    StateNotifierProvider<HealthRecordsNotifier, List<HealthRecord>>((ref) {
  return HealthRecordsNotifier();
});

class HealthRecordsNotifier extends StateNotifier<List<HealthRecord>> {
  HealthRecordsNotifier() : super(MockData.healthRecords);

  void addRecord(HealthRecord record) {
    state = [record, ...state];
  }

  void removeRecord(String id) {
    state = state.where((r) => r.id != id).toList();
  }
}

// Medicine reminders
final medicineRemindersProvider =
    StateNotifierProvider<MedicineNotifier, List<Medicine>>((ref) {
  return MedicineNotifier();
});

class MedicineNotifier extends StateNotifier<List<Medicine>> {
  MedicineNotifier() : super(MockData.medicines);

  void addMedicine(Medicine medicine) {
    state = [...state, medicine];
  }

  void removeMedicine(String id) {
    state = state.where((m) => m.id != id).toList();
  }

  void toggleMedicine(String id) {
    state = state
        .map((m) => m.id == id ? m.copyWith(isActive: !m.isActive) : m)
        .toList();
  }
}

// Symptom checker
final selectedSymptomsProvider = StateProvider<List<String>>((ref) => []);
final symptomDurationProvider = StateProvider<String>((ref) => '1-3 days');
final symptomSeverityProvider = StateProvider<double>((ref) => 5.0);

// Bottom nav index
final bottomNavIndexProvider = StateProvider<int>((ref) => 0);

// Loading states
final isLoadingProvider = StateProvider<bool>((ref) => false);
