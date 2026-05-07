import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:iconsax/iconsax.dart';
import 'package:cached_network_image/cached_network_image.dart';


import '../../core/constants/app_colors.dart';
import '../../core/constants/app_size.dart';
import '../../core/constants/app_strings.dart';
import '../../viewmodels/profile_viewmodel.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ProfileViewModel>().loadProfile();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ProfileViewModel>(
      builder: (context, vm, _) {
        return Stack(
          children: [
            Scaffold(
              backgroundColor: AppColors.background,
              body: vm.isLoading
                  ? const Center(
                      child:
                          CircularProgressIndicator(color: AppColors.primary))
                  : _buildContent(context, vm),
            ),
            if (vm.showLogoutDialog) _buildLogoutOverlay(context, vm),
          ],
        );
      },
    );
  }

  Widget _buildContent(BuildContext context, ProfileViewModel vm) {
    final user = vm.user;
    final textTheme = Theme.of(context).textTheme;

    return CustomScrollView(
      slivers: [
        // Header
        SliverToBoxAdapter(
          child: Container(
            decoration: const BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(32),
                bottomRight: Radius.circular(32),
              ),
            ),
            padding: EdgeInsets.only(
              top: MediaQuery.of(context).padding.top + AppSize.f25,
              bottom: AppSize.f20,
              left:AppSize .f20,
              right: AppSize.f25,
            ),
            child: Column(
              children: [
                // Three dots menu
                Align(
                  alignment: Alignment.centerRight,
                  child: IconButton(
                    onPressed: () {},
                    icon:  Icon(Iconsax.more_circle,
                        color: AppColors.white),
                  ),
                ),
                // Avatar
                Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.white, width: 3),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 15,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: ClipOval(
                    child: CachedNetworkImage(
                      imageUrl: user?.imageUrl ?? '',
                      width: 90,
                      height: 90,
                      fit: BoxFit.cover,
                      errorWidget: (_, __, ___) => Container(
                        width: 90,
                        height: 90,
                        color: AppColors.primaryLight,
                        child: const Icon(
                          Iconsax.user,
                          color: AppColors.primary,
                          size: 40,
                        ),
                      ),
                    ),
                  ),
                ),
                 SizedBox(height: AppSize.f20),
                Text(
                  user?.name ?? '',
                  style: textTheme.headlineMedium?.copyWith(
                    color: AppColors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                 SizedBox(height: AppSize.f20),

                // Stats row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _StatItem(
                      value: '${user?.heartRate ?? 0}bpm',
                      label: AppStrings.heartRate,
                      icon: Iconsax.heart,
                    ),
                    Container(
                        width: 1, height: 40, color: Colors.white30),
                    _StatItem(
                      value: '${user?.calories ?? 0}cal',
                      label: AppStrings.calories,
                      icon: Iconsax.flash_1,
                    ),
                    Container(
                        width: 1, height: 40, color: Colors.white30),
                    _StatItem(
                      value: '${user?.weightLbs.toInt() ?? 0}lbs',
                      label: AppStrings.kmAway,
                      icon: Iconsax.weight,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),

        SliverToBoxAdapter(child: SizedBox(height: AppSize.f20)),

        // Menu items
        SliverToBoxAdapter(
          child: Container(
            margin: EdgeInsets.symmetric(horizontal: AppSize.f20),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(AppSize.f20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 15,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Column(
              children: [
                _ProfileMenuItem(
                  icon: Iconsax.bookmark,
                  label: AppStrings.profileMySaved,
                  iconColor: AppColors.primary,
                  onTap: () {},
                ),
                _divider(),
                _ProfileMenuItem(
                  icon: Iconsax.calendar,
                  label: AppStrings.profileAppointment,
                  iconColor: AppColors.primary,
                  onTap: () {},
                ),
                _divider(),
                _ProfileMenuItem(
                  icon: Iconsax.card,
                  label: AppStrings.profilePayment,
                  iconColor: AppColors.primary,
                  onTap: () {},
                ),
                _divider(),
                _ProfileMenuItem(
                  icon: Iconsax.message_question,
                  label: AppStrings.profileMenueItem,
                  iconColor: AppColors.primary,
                  onTap: () {},
                ),
                _divider(),
                _ProfileMenuItem(
                  icon: Iconsax.logout,
                  label: AppStrings.profileLogotu,
                  iconColor: AppColors.error,
                  textColor: AppColors.error,
                  onTap: () =>
                      context.read<ProfileViewModel>().showLogoutConfirmation(),
                  showArrow: true,
                ),
              ],
            ),
          ),
        ),

         SliverToBoxAdapter(child: SizedBox(height:AppSize.f20)),
      ],
    );
  }

  Widget _divider() =>  Divider(
        height: 1,
        indent: AppSize.f20,
        endIndent: AppSize.f20,
        color: AppColors.divider,
      );

  Widget _buildLogoutOverlay(BuildContext context, ProfileViewModel vm) {
    final textTheme = Theme.of(context).textTheme;

    return GestureDetector(
      onTap: vm.dismissLogoutDialog,
      child: Container(
        color: Colors.black.withOpacity(0.5),
        child: Center(
          child: GestureDetector(
            onTap: () {}, // prevent dismiss on dialog tap
            child: Container(
              margin:  EdgeInsets.all(AppSize.f20),
              padding:  EdgeInsets.all(AppSize.f20),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(AppSize.f20),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(
                      color: AppColors.primaryLight,
                      borderRadius:
                          BorderRadius.circular(AppSize.f20),
                    ),
                    child: const Icon(
                      Iconsax.logout,
                      color: AppColors.primary,
                      size: 32,
                    ),
                  ),
                   SizedBox(height:AppSize.f20),
                  Text(
                    AppStrings.logoutTitle,
                    textAlign: TextAlign.center,
                    style: textTheme.titleMedium,
                  ),
                   SizedBox(height:AppSize.f20),
                  ElevatedButton(
                    onPressed: vm.isLoggingOut
                        ? null
                        : () async {
                            final success = await vm.confirmLogout();
                            if (success && context.mounted) {
                              // Navigate to login or show success
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                    content: Text('Logged out successfully')),
                              );
                            }
                          },
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 50),
                    ),
                    child: vm.isLoggingOut
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2,
                            ),
                          )
                        : Text(AppStrings.logoutConfirm),
                  ),
                   SizedBox(height: AppSize.f20),
                  TextButton(
                    onPressed: vm.dismissLogoutDialog,
                    child: Text(
                      AppStrings.logoutCancel,
                      style: textTheme.bodyLarge?.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String value;
  final String label;
  final IconData icon;

  const _StatItem({
    required this.value,
    required this.label,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      children: [
        Icon(icon, color: AppColors.white, size: 20),
        const SizedBox(height: 4),
        Text(
          value,
          style: textTheme.titleMedium?.copyWith(
            color: AppColors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: textTheme.bodySmall?.copyWith(color: Colors.white70),
        ),
      ],
    );
  }
}

class _ProfileMenuItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color iconColor;
  final Color? textColor;
  final VoidCallback? onTap;
  final bool showArrow;

  const _ProfileMenuItem({
    required this.icon,
    required this.label,
    required this.iconColor,
    this.textColor,
    this.onTap,
    this.showArrow = true,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return ListTile(
      onTap: onTap,
      contentPadding:  EdgeInsets.symmetric(
        horizontal:AppSize.f20,
        vertical: AppSize.f20,
      ),
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: iconColor.withOpacity(0.1),
          borderRadius: BorderRadius.circular(AppSize.f20),
        ),
        child: Icon(icon, color: iconColor, size: 20),
      ),
      title: Text(
        label,
        style: textTheme.bodyLarge?.copyWith(
          fontWeight: FontWeight.w500,
          color: textColor ?? AppColors.textPrimary,
        ),
      ),
      trailing: showArrow
          ? Icon(
              Icons.arrow_forward_ios_rounded,
              size: 16,
              color: textColor ?? AppColors.white,
            )
          : null,
    );
  }
}
