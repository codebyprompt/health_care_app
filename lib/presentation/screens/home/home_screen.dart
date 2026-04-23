import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/helpers.dart';
import '../../../core/widgets/common_widgets.dart';
import '../../providers/app_providers.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  bool _isRefreshing = false;

  Future<void> _onRefresh() async {
    setState(() => _isRefreshing = true);
    await Future.delayed(const Duration(milliseconds: 1500));
    if (mounted) {
      setState(() => _isRefreshing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final user = ref.watch(currentUserProvider);
    final greeting = AppHelpers.getGreeting();

    return Scaffold(
      body: RefreshIndicator(
        onRefresh: _onRefresh,
        color: AppColors.primary,
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(
            parent: BouncingScrollPhysics(),
          ),
          slivers: [
            // App Bar
            SliverAppBar(
              expandedHeight: 120,
              floating: true,
              pinned: false,
              backgroundColor: isDark ? AppColors.darkBackground : AppColors.background,
              flexibleSpace: FlexibleSpaceBar(
                background: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '$greeting 👋',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                    color: isDark
                                        ? AppColors.darkTextSecondary
                                        : AppColors.textSecondary,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  user?.name ?? 'User',
                                  style: TextStyle(
                                    fontSize: 26,
                                    fontWeight: FontWeight.w700,
                                    color: isDark
                                        ? AppColors.darkTextPrimary
                                        : AppColors.textPrimary,
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                // Dark mode toggle
                                IconButton(
                                  onPressed: () {
                                    ref.read(themeModeProvider.notifier).state =
                                        !ref.read(themeModeProvider);
                                  },
                                  icon: Icon(
                                    isDark
                                        ? Icons.light_mode_rounded
                                        : Icons.dark_mode_rounded,
                                    color: isDark
                                        ? AppColors.darkTextSecondary
                                        : AppColors.textSecondary,
                                  ),
                                ),
                                const SizedBox(width: 4),
                                // Avatar
                                Container(
                                  width: 44,
                                  height: 44,
                                  decoration: BoxDecoration(
                                    gradient: AppColors.primaryGradient,
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                  child: Center(
                                    child: Text(
                                      AppHelpers.getInitials(
                                          user?.name ?? 'U'),
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w700,
                                        fontSize: 16,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            // Content
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Disclaimer
                    const DisclaimerBanner(compact: true)
                        .animate()
                        .fadeIn(duration: 400.ms)
                        .slideY(begin: 0.1),

                    const SizedBox(height: 20),

                    // Health summary section
                    Text(
                      'Health Summary',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: isDark
                            ? AppColors.darkTextPrimary
                            : AppColors.textPrimary,
                      ),
                    ).animate(delay: 100.ms).fadeIn().slideX(begin: -0.05),

                    const SizedBox(height: 14),

                    // Health cards grid
                    Row(
                      children: [
                        Expanded(
                          child: const HealthMetricCard(
                            title: 'Steps',
                            value: '6,240',
                            unit: 'steps',
                            icon: Icons.directions_walk_rounded,
                            color: AppColors.primary,
                          )
                              .animate(delay: 200.ms)
                              .fadeIn()
                              .slideY(begin: 0.15),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: const HealthMetricCard(
                            title: 'Heart Rate',
                            value: '72',
                            unit: 'bpm',
                            icon: Icons.favorite_rounded,
                            color: AppColors.accent2,
                          )
                              .animate(delay: 300.ms)
                              .fadeIn()
                              .slideY(begin: 0.15),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        Expanded(
                          child: const HealthMetricCard(
                            title: 'Sleep',
                            value: '7.5',
                            unit: 'hours',
                            icon: Icons.bedtime_rounded,
                            color: AppColors.secondary,
                          )
                              .animate(delay: 400.ms)
                              .fadeIn()
                              .slideY(begin: 0.15),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: const HealthMetricCard(
                            title: 'Water',
                            value: '1.8',
                            unit: 'litres',
                            icon: Icons.water_drop_rounded,
                            color: AppColors.accent4,
                          )
                              .animate(delay: 500.ms)
                              .fadeIn()
                              .slideY(begin: 0.15),
                        ),
                      ],
                    ),

                    const SizedBox(height: 28),

                    // Quick actions
                    Text(
                      'Quick Actions',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: isDark
                            ? AppColors.darkTextPrimary
                            : AppColors.textPrimary,
                      ),
                    ).animate(delay: 500.ms).fadeIn().slideX(begin: -0.05),

                    const SizedBox(height: 14),

                    // Quick action cards
                    SizedBox(
                      height: 130,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        clipBehavior: Clip.none,
                        children: [
                          _QuickActionCard(
                            icon: Icons.search_rounded,
                            title: 'Check\nSymptoms',
                            gradient: const LinearGradient(
                              colors: [Color(0xFF0D9488), Color(0xFF06B6D4)],
                            ),
                            onTap: () => context.push('/symptom-checker'),
                          ).animate(delay: 600.ms).fadeIn().slideX(begin: 0.1),
                          const SizedBox(width: 14),
                          _QuickActionCard(
                            icon: Icons.upload_file_rounded,
                            title: 'Upload\nReport',
                            gradient: const LinearGradient(
                              colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
                            ),
                            onTap: () {
                              ref.read(bottomNavIndexProvider.notifier).state = 1;
                              context.go('/records');
                            },
                          ).animate(delay: 700.ms).fadeIn().slideX(begin: 0.1),
                          const SizedBox(width: 14),
                          _QuickActionCard(
                            icon: Icons.smart_toy_rounded,
                            title: 'Ask\nAI',
                            gradient: const LinearGradient(
                              colors: [Color(0xFFF59E0B), Color(0xFFEC4899)],
                            ),
                            onTap: () => context.push('/chat'),
                          ).animate(delay: 800.ms).fadeIn().slideX(begin: 0.1),
                          const SizedBox(width: 14),
                          _QuickActionCard(
                            icon: Icons.calendar_month_rounded,
                            title: 'Book\nDoctor',
                            gradient: const LinearGradient(
                              colors: [Color(0xFF22C55E), Color(0xFF0D9488)],
                            ),
                            onTap: () {
                              ref.read(bottomNavIndexProvider.notifier).state = 3;
                              context.go('/doctors');
                            },
                          ).animate(delay: 900.ms).fadeIn().slideX(begin: 0.1),
                        ],
                      ),
                    ),

                    const SizedBox(height: 28),

                    // AI assistant promo
                    _AiPromoCard(
                      onTap: () => context.push('/chat'),
                    ).animate(delay: 900.ms).fadeIn().slideY(begin: 0.1),

                    const SizedBox(height: 28),

                    // Upcoming reminder section
                    Text(
                      'Upcoming Reminders',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: isDark
                            ? AppColors.darkTextPrimary
                            : AppColors.textPrimary,
                      ),
                    ).animate(delay: 1000.ms).fadeIn().slideX(begin: -0.05),

                    const SizedBox(height: 14),

                    // Medicine reminder cards
                    ...List.generate(2, (index) {
                      final medicines = ['Paracetamol 500mg', 'Cetirizine 10mg'];
                      final times = ['08:00 AM', '10:00 PM'];
                      final icons = [Icons.medication_rounded, Icons.nights_stay_rounded];
                      final colors = [AppColors.accent1, AppColors.secondary];

                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: GlassCard(
                          padding: const EdgeInsets.all(16),
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: colors[index].withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                child: Icon(
                                  icons[index],
                                  color: colors[index],
                                  size: 24,
                                ),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      medicines[index],
                                      style: TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w600,
                                        color: isDark
                                            ? AppColors.darkTextPrimary
                                            : AppColors.textPrimary,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      times[index],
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
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 6),
                                decoration: BoxDecoration(
                                  color: AppColors.success.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: const Text(
                                  'Active',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.success,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                          .animate(delay: (1100 + index * 100).ms)
                          .fadeIn()
                          .slideX(begin: 0.05);
                    }),

                    const SizedBox(height: 100),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _QuickActionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final Gradient gradient;
  final VoidCallback onTap;

  const _QuickActionCard({
    required this.icon,
    required this.title,
    required this.gradient,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 120,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: gradient,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: (gradient as LinearGradient)
                  .colors[0]
                  .withOpacity(0.3),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: Colors.white, size: 24),
            ),
            const Spacer(),
            Text(
              title,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: Colors.white,
                height: 1.3,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AiPromoCard extends StatelessWidget {
  final VoidCallback onTap;
  const _AiPromoCard({required this.onTap});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF0F172A), Color(0xFF1E293B)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(22),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.15),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.primaryLight.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      '✨ AI Powered',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primaryLight,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Ask your Health Assistant',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Get instant answers to your health questions',
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.white.withOpacity(0.6),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Icon(
                Icons.smart_toy_rounded,
                color: Colors.white,
                size: 30,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
