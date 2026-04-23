import '../models/models.dart';

class MockData {
  static final List<Doctor> doctors = [
    const Doctor(
      id: '1',
      name: 'Dr. Priya Sharma',
      specialty: 'Cardiologist',
      rating: 4.9,
      experience: 15,
      hospital: 'Apollo Hospital',
      fee: 800,
      imageUrl: 'https://i.pravatar.cc/300?img=1',
      availableSlots: ['9:00 AM', '10:00 AM', '11:30 AM', '2:00 PM', '4:00 PM'],
    ),
    const Doctor(
      id: '2',
      name: 'Dr. Rajesh Kumar',
      specialty: 'General Physician',
      rating: 4.7,
      experience: 12,
      hospital: 'Fortis Hospital',
      fee: 500,
      imageUrl: 'https://i.pravatar.cc/300?img=3',
      availableSlots: ['8:00 AM', '10:30 AM', '1:00 PM', '3:30 PM', '5:00 PM'],
    ),
    const Doctor(
      id: '3',
      name: 'Dr. Ananya Patel',
      specialty: 'Dermatologist',
      rating: 4.8,
      experience: 10,
      hospital: 'Max Healthcare',
      fee: 700,
      imageUrl: 'https://i.pravatar.cc/300?img=5',
      availableSlots: ['9:30 AM', '11:00 AM', '2:30 PM', '4:30 PM'],
    ),
    const Doctor(
      id: '4',
      name: 'Dr. Vikram Singh',
      specialty: 'Orthopedic',
      rating: 4.6,
      experience: 18,
      hospital: 'AIIMS',
      fee: 1000,
      imageUrl: 'https://i.pravatar.cc/300?img=7',
      availableSlots: ['10:00 AM', '12:00 PM', '3:00 PM', '5:30 PM'],
    ),
    const Doctor(
      id: '5',
      name: 'Dr. Sneha Reddy',
      specialty: 'Neurologist',
      rating: 4.9,
      experience: 20,
      hospital: 'Narayana Health',
      fee: 1200,
      imageUrl: 'https://i.pravatar.cc/300?img=9',
      availableSlots: ['8:30 AM', '11:00 AM', '1:30 PM', '4:00 PM'],
    ),
    const Doctor(
      id: '6',
      name: 'Dr. Arjun Mehta',
      specialty: 'ENT Specialist',
      rating: 4.5,
      experience: 8,
      hospital: 'Medanta Hospital',
      fee: 600,
      imageUrl: 'https://i.pravatar.cc/300?img=11',
      availableSlots: ['9:00 AM', '11:30 AM', '2:00 PM', '4:30 PM'],
    ),
  ];

  static final List<Symptom> symptoms = [
    Symptom(id: '1', name: 'Headache', iconType: IconType.head),
    Symptom(id: '2', name: 'Fever', iconType: IconType.general),
    Symptom(id: '3', name: 'Cough', iconType: IconType.throat),
    Symptom(id: '4', name: 'Sore Throat', iconType: IconType.throat),
    Symptom(id: '5', name: 'Stomach Pain', iconType: IconType.stomach),
    Symptom(id: '6', name: 'Chest Pain', iconType: IconType.chest),
    Symptom(id: '7', name: 'Joint Pain', iconType: IconType.joint),
    Symptom(id: '8', name: 'Back Pain', iconType: IconType.joint),
    Symptom(id: '9', name: 'Nausea', iconType: IconType.stomach),
    Symptom(id: '10', name: 'Fatigue', iconType: IconType.general),
    Symptom(id: '11', name: 'Dizziness', iconType: IconType.head),
    Symptom(id: '12', name: 'Shortness of Breath', iconType: IconType.chest),
    Symptom(id: '13', name: 'Skin Rash', iconType: IconType.skin),
    Symptom(id: '14', name: 'Eye Pain', iconType: IconType.eye),
    Symptom(id: '15', name: 'Runny Nose', iconType: IconType.general),
    Symptom(id: '16', name: 'Body Ache', iconType: IconType.general),
  ];

  static final List<HealthRecord> healthRecords = [
    HealthRecord(
      id: '1',
      title: 'Complete Blood Count',
      category: 'Blood Test',
      date: DateTime.now().subtract(const Duration(days: 5)),
      fileType: 'PDF',
    ),
    HealthRecord(
      id: '2',
      title: 'Chest X-Ray Report',
      category: 'X-Ray',
      date: DateTime.now().subtract(const Duration(days: 15)),
      fileType: 'Image',
    ),
    HealthRecord(
      id: '3',
      title: 'ECG Report',
      category: 'Heart',
      date: DateTime.now().subtract(const Duration(days: 30)),
      fileType: 'PDF',
    ),
  ];

  static final List<Medicine> medicines = [
    const Medicine(
      id: '1',
      name: 'Paracetamol',
      dosage: '500mg',
      frequency: 'Twice daily',
      time: '08:00 AM',
      notes: 'After food',
    ),
    const Medicine(
      id: '2',
      name: 'Cetirizine',
      dosage: '10mg',
      frequency: 'Once daily',
      time: '10:00 PM',
      notes: 'Before sleep',
    ),
    const Medicine(
      id: '3',
      name: 'Vitamin D3',
      dosage: '60000 IU',
      frequency: 'Weekly',
      time: '09:00 AM',
      notes: 'With milk',
    ),
  ];

  static const List<String> chatPrompts = [
    'I have a headache',
    'Fever for 2 days',
    'Feeling tired lately',
    'Stomach pain after eating',
    'Difficulty sleeping',
    'Skin rash on arms',
  ];

  static final Map<String, String> aiResponses = {
    'headache': '''I understand you're experiencing a headache. Here are some common causes and suggestions:

**Possible Causes:**
• Tension or stress
• Dehydration
• Eye strain
• Lack of sleep

**Suggestions:**
• Stay hydrated - drink at least 8 glasses of water
• Rest in a dark, quiet room
• Apply a cold compress to your forehead
• Practice deep breathing exercises

⚠️ If headaches persist for more than 3 days, are sudden and severe, or accompanied by vision changes, please consult a doctor immediately.''',

    'fever': '''I'm sorry to hear you have a fever. Here's what you should know:

**Immediate Steps:**
• Rest and stay hydrated
• Take paracetamol (as directed)
• Monitor temperature regularly
• Wear light, comfortable clothing

**When to See a Doctor:**
• Fever above 103°F (39.4°C)
• Fever lasting more than 3 days
• Accompanied by severe headache, rash or stiff neck
• Difficulty breathing

⚠️ For children or elderly, consult a doctor for any fever above 100.4°F.''',

    'tired': '''Feeling tired can have many causes. Let me help:

**Common Causes:**
• Poor sleep quality
• Stress and anxiety
• Nutritional deficiencies (Iron, B12, Vitamin D)
• Dehydration
• Sedentary lifestyle

**Recommendations:**
• Aim for 7-9 hours of quality sleep
• Exercise regularly (30 min/day)
• Eat a balanced diet rich in iron and vitamins
• Stay hydrated
• Practice stress management

⚠️ If fatigue persists for more than 2 weeks, consult a doctor to rule out underlying conditions.''',

    'stomach': '''Stomach pain can be concerning. Here's some guidance:

**Possible Causes:**
• Indigestion or acid reflux
• Food intolerance
• Gas and bloating
• Stress-related

**Home Remedies:**
• Drink warm water or ginger tea
• Eat smaller, more frequent meals
• Avoid spicy and oily foods
• Try the BRAT diet (Bananas, Rice, Applesauce, Toast)

⚠️ Seek immediate medical attention if pain is severe, persistent, or accompanied by vomiting blood.''',

    'default': '''Thank you for sharing your concern. While I can provide general health information, I recommend:

**General Tips:**
• Stay hydrated and maintain a balanced diet
• Get regular exercise (at least 30 minutes daily)
• Ensure 7-9 hours of quality sleep
• Manage stress through meditation or deep breathing
• Keep up with regular health check-ups

⚠️ Remember, I'm an AI assistant and cannot provide medical diagnoses. Please consult a healthcare professional for personalized medical advice.''',
  };

  static String getAiResponse(String message) {
    final lower = message.toLowerCase();
    if (lower.contains('headache') || lower.contains('head')) {
      return aiResponses['headache']!;
    }
    if (lower.contains('fever') || lower.contains('temperature')) {
      return aiResponses['fever']!;
    }
    if (lower.contains('tired') || lower.contains('fatigue') || lower.contains('energy')) {
      return aiResponses['tired']!;
    }
    if (lower.contains('stomach') || lower.contains('belly') || lower.contains('nausea')) {
      return aiResponses['stomach']!;
    }
    return aiResponses['default']!;
  }

  static List<SymptomResult> getSymptomResults(List<String> selectedSymptoms, double severity) {
    if (selectedSymptoms.any((s) => s.toLowerCase().contains('headache') || s.toLowerCase().contains('fever'))) {
      return [
        SymptomResult(
          condition: 'Common Cold / Flu',
          probability: 0.72,
          severity: severity > 6 ? 'Moderate' : 'Mild',
          recommendation: 'Rest, stay hydrated, and take OTC medication. See a doctor if symptoms persist beyond 5 days.',
          possibleCauses: ['Viral infection', 'Weather change', 'Weak immunity'],
        ),
        SymptomResult(
          condition: 'Tension Headache',
          probability: 0.58,
          severity: 'Mild',
          recommendation: 'Rest in a dark room, stay hydrated, and practice relaxation techniques.',
          possibleCauses: ['Stress', 'Poor posture', 'Eye strain', 'Dehydration'],
        ),
      ];
    }
    if (selectedSymptoms.any((s) => s.toLowerCase().contains('chest') || s.toLowerCase().contains('breath'))) {
      return [
        SymptomResult(
          condition: 'Respiratory Issue',
          probability: 0.65,
          severity: severity > 6 ? 'Moderate to Severe' : 'Mild',
          recommendation: 'Please consult a doctor immediately if you experience chest pain with breathing difficulty.',
          possibleCauses: ['Anxiety', 'Respiratory infection', 'Muscle strain'],
        ),
      ];
    }
    return [
      SymptomResult(
        condition: 'General Discomfort',
        probability: 0.55,
        severity: severity > 6 ? 'Moderate' : 'Mild',
        recommendation: 'Monitor your symptoms. If they worsen or persist, consult a healthcare professional.',
        possibleCauses: ['Stress', 'Lifestyle factors', 'Nutritional deficiency'],
      ),
    ];
  }
}
