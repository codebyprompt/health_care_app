import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/common_widgets.dart';
import '../../../data/models/models.dart';
import '../../../data/repositories/mock_data.dart';

class SymptomCheckerScreen extends ConsumerStatefulWidget {
  const SymptomCheckerScreen({super.key});

  @override
  ConsumerState<SymptomCheckerScreen> createState() =>
      _SymptomCheckerScreenState();
}

class _SymptomCheckerScreenState extends ConsumerState<SymptomCheckerScreen> {
  int _currentStep = 0;
  final _pageController = PageController();
  String _selectedDuration = '1-3 days';
  double _severity = 5.0;
  List<Symptom> _symptoms = [];
  List<SymptomResult>? _results;
  bool _isAnalyzing = false;

  final List<String> _durations = [
    'Less than 1 day',
    '1-3 days',
    '3-7 days',
    '1-2 weeks',
    'More than 2 weeks',
  ];

  @override
  void initState() {
    super.initState();
    _symptoms = MockData.symptoms
        .map((s) => Symptom(id: s.id, name: s.name, iconType: s.iconType))
        .toList();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  List<Symptom> get _selectedSymptoms =>
      _symptoms.where((s) => s.isSelected).toList();

  void _nextStep() {
    if (_currentStep < 2) {
      setState(() => _currentStep++);
      _pageController.animateToPage(
        _currentStep,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeOutCubic,
      );
    } else {
      _analyzeSymptoms();
    }
  }

  void _prevStep() {
    if (_currentStep > 0) {
      setState(() => _currentStep--);
      _pageController.animateToPage(
        _currentStep,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeOutCubic,
      );
    }
  }

  void _analyzeSymptoms() async {
    setState(() => _isAnalyzing = true);

    await Future.delayed(const Duration(milliseconds: 2000));

    if (mounted) {
      final selectedNames = _selectedSymptoms.map((s) => s.name).toList();
      setState(() {
        _results = MockData.getSymptomResults(selectedNames, _severity);
        _isAnalyzing = false;
        _currentStep = 3;
      });
      _pageController.animateToPage(
        3,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeOutCubic,
      );
    }
  }

  IconData _getSymptomIcon(IconType type) {
    switch (type) {
      case IconType.head:
        return Icons.face_rounded;
      case IconType.stomach:
        return Icons.sick_rounded;
      case IconType.chest:
        return Icons.air_rounded;
      case IconType.throat:
        return Icons.record_voice_over_rounded;
      case IconType.skin:
        return Icons.pan_tool_rounded;
      case IconType.joint:
        return Icons.accessibility_new_rounded;
      case IconType.eye:
        return Icons.visibility_rounded;
      default:
        return Icons.health_and_safety_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_rounded, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Symptom Checker',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: isDark ? AppColors.darkTextPrimary : AppColors.textPrimary,
          ),
        ),
      ),
      body: Column(
        children: [
          // Progress indicator
          if (_currentStep < 3)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              child: Row(
                children: List.generate(3, (index) {
                  return Expanded(
                    child: Container(
                      height: 4,
                      margin: const EdgeInsets.symmetric(horizontal: 3),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(2),
                        color: index <= _currentStep
                            ? AppColors.primary
                            : (isDark
                                ? AppColors.darkInputFill
                                : AppColors.inputFill),
                      ),
                    ),
                  );
                }),
              ).animate().fadeIn(),
            ),

          // Disclaimer
          const DisclaimerBanner(compact: true),

          // Pages
          Expanded(
            child: PageView(
              controller: _pageController,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                _buildSymptomSelection(isDark),
                _buildDurationSelection(isDark),
                _buildSeveritySelection(isDark),
                if (_results != null) _buildResults(isDark),
              ],
            ),
          ),

          // Bottom actions
          if (_currentStep < 3 && !_isAnalyzing)
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkCard : Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(isDark ? 0.2 : 0.04),
                    blurRadius: 10,
                    offset: const Offset(0, -2),
                  ),
                ],
              ),
              child: SafeArea(
                top: false,
                child: Row(
                  children: [
                    if (_currentStep > 0)
                      Expanded(
                        child: OutlinedButton(
                          onPressed: _prevStep,
                          child: const Text('Back'),
                        ),
                      ),
                    if (_currentStep > 0) const SizedBox(width: 14),
                    Expanded(
                      flex: _currentStep == 0 ? 1 : 1,
                      child: ElevatedButton(
                        onPressed: _selectedSymptoms.isEmpty && _currentStep == 0
                            ? null
                            : _nextStep,
                        child: Text(
                          _currentStep == 2 ? 'Analyze' : 'Continue',
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildSymptomSelection(bool isDark) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'What symptoms are you experiencing?',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: isDark ? AppColors.darkTextPrimary : AppColors.textPrimary,
            ),
          ).animate().fadeIn().slideX(begin: -0.05),
          const SizedBox(height: 6),
          Text(
            'Select all that apply',
            style: TextStyle(
              fontSize: 14,
              color: isDark
                  ? AppColors.darkTextSecondary
                  : AppColors.textSecondary,
            ),
          ).animate(delay: 100.ms).fadeIn(),
          const SizedBox(height: 20),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: _symptoms.asMap().entries.map((entry) {
              final index = entry.key;
              final symptom = entry.value;
              return GestureDetector(
                onTap: () {
                  setState(() => symptom.isSelected = !symptom.isSelected);
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: symptom.isSelected
                        ? AppColors.primary.withOpacity(0.1)
                        : (isDark ? AppColors.darkInputFill : AppColors.inputFill),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: symptom.isSelected
                          ? AppColors.primary
                          : Colors.transparent,
                      width: 1.5,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        _getSymptomIcon(symptom.iconType),
                        size: 18,
                        color: symptom.isSelected
                            ? AppColors.primary
                            : (isDark
                                ? AppColors.darkTextSecondary
                                : AppColors.textSecondary),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        symptom.name,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: symptom.isSelected
                              ? FontWeight.w600
                              : FontWeight.w500,
                          color: symptom.isSelected
                              ? AppColors.primary
                              : (isDark
                                  ? AppColors.darkTextPrimary
                                  : AppColors.textPrimary),
                        ),
                      ),
                      if (symptom.isSelected) ...[
                        const SizedBox(width: 6),
                        const Icon(
                          Icons.check_circle_rounded,
                          size: 16,
                          color: AppColors.primary,
                        ),
                      ],
                    ],
                  ),
                ),
              )
                  .animate(delay: (index * 50).ms)
                  .fadeIn(duration: 300.ms)
                  .scale(begin: const Offset(0.95, 0.95));
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildDurationSelection(bool isDark) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'How long have you had these symptoms?',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: isDark ? AppColors.darkTextPrimary : AppColors.textPrimary,
            ),
          ).animate().fadeIn().slideX(begin: -0.05),
          const SizedBox(height: 20),
          ...List.generate(_durations.length, (index) {
            final duration = _durations[index];
            final isSelected = _selectedDuration == duration;
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: GestureDetector(
                onTap: () => setState(() => _selectedDuration = duration),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppColors.primary.withOpacity(0.1)
                        : (isDark ? AppColors.darkInputFill : AppColors.inputFill),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color:
                          isSelected ? AppColors.primary : Colors.transparent,
                      width: 1.5,
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        isSelected
                            ? Icons.radio_button_checked_rounded
                            : Icons.radio_button_off_rounded,
                        color: isSelected
                            ? AppColors.primary
                            : (isDark
                                ? AppColors.darkTextHint
                                : AppColors.textHint),
                      ),
                      const SizedBox(width: 14),
                      Text(
                        duration,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight:
                              isSelected ? FontWeight.w600 : FontWeight.w500,
                          color: isSelected
                              ? AppColors.primary
                              : (isDark
                                  ? AppColors.darkTextPrimary
                                  : AppColors.textPrimary),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            )
                .animate(delay: (index * 100).ms)
                .fadeIn()
                .slideX(begin: 0.05);
          }),
        ],
      ),
    );
  }

  Widget _buildSeveritySelection(bool isDark) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'How severe are your symptoms?',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: isDark ? AppColors.darkTextPrimary : AppColors.textPrimary,
            ),
          ).animate().fadeIn().slideX(begin: -0.05),
          const SizedBox(height: 8),
          Text(
            'Rate on a scale of 1-10',
            style: TextStyle(
              fontSize: 14,
              color: isDark
                  ? AppColors.darkTextSecondary
                  : AppColors.textSecondary,
            ),
          ).animate(delay: 100.ms).fadeIn(),
          const SizedBox(height: 40),
          // Severity number
          Center(
            child: Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    _severity <= 3
                        ? AppColors.success
                        : _severity <= 6
                            ? AppColors.warning
                            : AppColors.error,
                    _severity <= 3
                        ? AppColors.primary
                        : _severity <= 6
                            ? AppColors.accent1
                            : const Color(0xFFDC2626),
                  ],
                ),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: (_severity <= 3
                            ? AppColors.success
                            : _severity <= 6
                                ? AppColors.warning
                                : AppColors.error)
                        .withOpacity(0.3),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Center(
                child: Text(
                  _severity.round().toString(),
                  style: const TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ).animate(delay: 200.ms).scale(begin: const Offset(0.8, 0.8)),
          const SizedBox(height: 12),
          Center(
            child: Text(
              _severity <= 3
                  ? 'Mild'
                  : _severity <= 6
                      ? 'Moderate'
                      : 'Severe',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: _severity <= 3
                    ? AppColors.success
                    : _severity <= 6
                        ? AppColors.warning
                        : AppColors.error,
              ),
            ),
          ),
          const SizedBox(height: 40),
          // Slider
          SliderTheme(
            data: SliderThemeData(
              activeTrackColor: _severity <= 3
                  ? AppColors.success
                  : _severity <= 6
                      ? AppColors.warning
                      : AppColors.error,
              inactiveTrackColor: isDark
                  ? AppColors.darkInputFill
                  : AppColors.inputFill,
              thumbColor: Colors.white,
              overlayColor: (_severity <= 3
                      ? AppColors.success
                      : _severity <= 6
                          ? AppColors.warning
                          : AppColors.error)
                  .withOpacity(0.2),
              trackHeight: 8,
              thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 14),
            ),
            child: Slider(
              value: _severity,
              min: 1,
              max: 10,
              divisions: 9,
              onChanged: (v) => setState(() => _severity = v),
            ),
          ).animate(delay: 300.ms).fadeIn(),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Mild',
                style: TextStyle(
                  fontSize: 12,
                  color: isDark
                      ? AppColors.darkTextHint
                      : AppColors.textHint,
                ),
              ),
              Text(
                'Severe',
                style: TextStyle(
                  fontSize: 12,
                  color: isDark
                      ? AppColors.darkTextHint
                      : AppColors.textHint,
                ),
              ),
            ],
          ),
          const SizedBox(height: 32),
          // Summary
          GlassCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Summary',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: isDark
                        ? AppColors.darkTextPrimary
                        : AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 12),
                _SummaryRow(
                  label: 'Symptoms',
                  value: _selectedSymptoms.map((s) => s.name).join(', '),
                  isDark: isDark,
                ),
                const SizedBox(height: 8),
                _SummaryRow(
                  label: 'Duration',
                  value: _selectedDuration,
                  isDark: isDark,
                ),
                const SizedBox(height: 8),
                _SummaryRow(
                  label: 'Severity',
                  value: '${_severity.round()}/10',
                  isDark: isDark,
                ),
              ],
            ),
          ).animate(delay: 400.ms).fadeIn().slideY(begin: 0.1),
        ],
      ),
    );
  }

  Widget _buildResults(bool isDark) {
    if (_isAnalyzing) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircularProgressIndicator(color: AppColors.primary),
            const SizedBox(height: 20),
            Text(
              'Analyzing your symptoms...',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: isDark
                    ? AppColors.darkTextSecondary
                    : AppColors.textSecondary,
              ),
            ),
          ],
        ),
      );
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.analytics_rounded,
                  color: AppColors.primary,
                  size: 24,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Analysis Results',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: isDark
                            ? AppColors.darkTextPrimary
                            : AppColors.textPrimary,
                      ),
                    ),
                    Text(
                      'Based on your symptoms',
                      style: TextStyle(
                        fontSize: 13,
                        color: isDark
                            ? AppColors.darkTextSecondary
                            : AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ).animate().fadeIn().slideX(begin: -0.05),
          const SizedBox(height: 8),
          const DisclaimerBanner(compact: true),
          const SizedBox(height: 16),
          ..._results!.asMap().entries.map((entry) {
            final index = entry.key;
            final result = entry.value;
            return Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: GlassCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            result.condition,
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: isDark
                                  ? AppColors.darkTextPrimary
                                  : AppColors.textPrimary,
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: _getSeverityColor(result.severity)
                                .withOpacity(0.1),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            result.severity,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: _getSeverityColor(result.severity),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    // Probability bar
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Likelihood',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: isDark
                                    ? AppColors.darkTextSecondary
                                    : AppColors.textSecondary,
                              ),
                            ),
                            Text(
                              '${(result.probability * 100).round()}%',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                                color: AppColors.primary,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: LinearProgressIndicator(
                            value: result.probability,
                            minHeight: 6,
                            backgroundColor: isDark
                                ? AppColors.darkInputFill
                                : AppColors.inputFill,
                            valueColor: const AlwaysStoppedAnimation(
                              AppColors.primary,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    // Possible causes
                    Text(
                      'Possible Causes:',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: isDark
                            ? AppColors.darkTextPrimary
                            : AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: result.possibleCauses.map((cause) {
                        return Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: isDark
                                ? AppColors.darkInputFill
                                : AppColors.inputFill,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            cause,
                            style: TextStyle(
                              fontSize: 12,
                              color: isDark
                                  ? AppColors.darkTextSecondary
                                  : AppColors.textSecondary,
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 16),
                    // Recommendation
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: AppColors.info.withOpacity(isDark ? 0.1 : 0.06),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: AppColors.info.withOpacity(0.2),
                        ),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(
                            Icons.recommend_rounded,
                            color: AppColors.info,
                            size: 20,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Recommended Action',
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.info,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  result.recommendation,
                                  style: TextStyle(
                                    fontSize: 13,
                                    height: 1.4,
                                    color: isDark
                                        ? AppColors.darkTextSecondary
                                        : AppColors.textSecondary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            )
                .animate(delay: (index * 200).ms)
                .fadeIn()
                .slideY(begin: 0.1);
          }),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.check_rounded),
              label: const Text('Done'),
            ),
          ).animate(delay: 600.ms).fadeIn(),
          const SizedBox(height: 32),
        ],
      ),
    );
  }

  Color _getSeverityColor(String severity) {
    switch (severity.toLowerCase()) {
      case 'mild':
        return AppColors.success;
      case 'moderate':
        return AppColors.warning;
      case 'severe':
      case 'moderate to severe':
        return AppColors.error;
      default:
        return AppColors.info;
    }
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isDark;

  const _SummaryRow({
    required this.label,
    required this.value,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 80,
          child: Text(
            label,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: isDark ? AppColors.darkTextHint : AppColors.textHint,
            ),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: isDark
                  ? AppColors.darkTextPrimary
                  : AppColors.textPrimary,
            ),
          ),
        ),
      ],
    );
  }
}
