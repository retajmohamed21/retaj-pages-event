import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:iconsax/iconsax.dart';


import '../../core/constants/app_colors.dart';
import '../../core/constants/app_size.dart';
import '../../core/constants/app_strings.dart';
import '../../viewmodels/doctor_viewmodel.dart';
import '../../widgets/doctor/doctor_card.dart';
import '../../widgets/home/home_widgets.dart' as hw;
import '../profile/profile_screen.dart';

class TopDoctorScreen extends StatefulWidget {
  const TopDoctorScreen({super.key});

  @override
  State<TopDoctorScreen> createState() => _TopDoctorScreenState();
}

class _TopDoctorScreenState extends State<TopDoctorScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<DoctorViewModel>().loadDoctors();
    });
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(AppStrings.topDoctor, style: textTheme.titleLarge),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Iconsax.more_circle, color: AppColors.textSecondary),
          ),
        ],
      ),
      body: Column(
        children: [
          // Search bar
          Padding(
            padding:  EdgeInsets.symmetric(
              horizontal: AppSize.f20,
              vertical: AppSize.f20,
            ),
            child: hw.SearchBar(
              onChanged: (q) => context.read<DoctorViewModel>().onSearchChanged(q),
            ),
          ),

          // Doctor List
          Expanded(
            child: Consumer<DoctorViewModel>(
              builder: (context, vm, _) {
                if (vm.isLoading) {
                  return const Center(
                    child: CircularProgressIndicator(color: AppColors.primary),
                  );
                }

                if (vm.doctors.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Iconsax.search_normal,
                          size: 60,
                          color: AppColors.white,
                        ),
                        SizedBox(height: AppSize.f25),
                        Text(
                          'No doctors found',
                          style: textTheme.bodyLarge?.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  );
                }

                return ListView.builder(
                  padding:  EdgeInsets.all(AppSize.f20),
                  itemCount: vm.doctors.length,
                  itemBuilder: (context, i) => DoctorListCard(
                    doctor: vm.doctors[i],
                    onTap: () {},
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
