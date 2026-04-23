class AppConstants {
  static const String appName = 'HealthAI';
  static const String appTagline = 'Your Smart Health Companion';
  static const String disclaimer =
      '⚠️ This app is not a medical diagnosis tool. Always consult a qualified healthcare professional for medical advice.';
  static const String chatDisclaimer =
      'This is informational only. Please consult a doctor for medical advice.';

  // API endpoints (mock)
  static const String baseUrl = 'https://api.healthai.mock';
  static const String loginEndpoint = '/auth/login';
  static const String verifyOtpEndpoint = '/auth/verify-otp';
  static const String symptomsEndpoint = '/symptoms';
  static const String chatEndpoint = '/chat';
  static const String doctorsEndpoint = '/doctors';
  static const String healthRecordsEndpoint = '/health-records';

  // Storage keys
  static const String tokenKey = 'auth_token';
  static const String userKey = 'user_data';
  static const String themeKey = 'theme_mode';
  static const String onboardingKey = 'onboarding_done';

  // Animation durations
  static const Duration shortAnimation = Duration(milliseconds: 200);
  static const Duration mediumAnimation = Duration(milliseconds: 350);
  static const Duration longAnimation = Duration(milliseconds: 500);
  static const Duration pageTransition = Duration(milliseconds: 400);
}

class AppSizes {
  static const double paddingXS = 4;
  static const double paddingSM = 8;
  static const double paddingMD = 16;
  static const double paddingLG = 24;
  static const double paddingXL = 32;
  static const double paddingXXL = 48;

  static const double radiusSM = 8;
  static const double radiusMD = 12;
  static const double radiusLG = 16;
  static const double radiusXL = 24;
  static const double radiusRound = 100;

  static const double iconSM = 20;
  static const double iconMD = 24;
  static const double iconLG = 32;
  static const double iconXL = 48;

  static const double cardElevation = 2;
  static const double maxContentWidth = 600;
}
