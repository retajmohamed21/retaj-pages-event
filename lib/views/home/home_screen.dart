import 'package:flutter/material.dart';
import 'package:medilink_flutter/core/routes/app_routes.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax/iconsax.dart';


import '../../core/constants/app_colors.dart';
import '../../core/constants/app_size.dart';
import '../../core/constants/app_strings.dart';
import '../../core/constants/height_manager.dart';
import '../../viewmodels/home_viewmodel.dart';
import '../../widgets/home/home_widgets.dart'
    hide SearchBar;
import '../../widgets/home/home_widgets.dart' as hw;
import '../../widgets/doctor/doctor_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<HomeViewModel>().initialize();
    });
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Consumer<HomeViewModel>(
          builder: (context, vm, _) {
            return CustomScrollView(
              slivers: [
                // App Bar
                SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(
                      AppSize.f20,
                      AppSize.f20,
                      AppSize.f20,
                      0,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              AppStrings.homeTitle,
                              style: textTheme.headlineMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        GestureDetector(
                          onTap: () {},
                          child: Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              color: AppColors.white,
                              borderRadius:
                                  BorderRadius.circular(AppSize.f20),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.08),
                                  blurRadius: 10,
                                )
                              ],
                            ),
                            child: const Icon(
                              Iconsax.notification,
                              color: AppColors.textSecondary,
                              size: 22,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Search
                SliverToBoxAdapter(
                  child: Padding(
                    padding:  EdgeInsets.all(AppSize.f20),
                    child: hw.SearchBar(
                      onChanged: vm.onSearchChanged,
                    ),
                  ),
                ),

                // Categories
                SliverToBoxAdapter(
                  child: Padding(
                    padding:  EdgeInsets.symmetric(
                        horizontal: AppSize.f20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CategoryItem(
                          icon: Iconsax.personalcard,
                          label: AppStrings.doctor,
                          isSelected: vm.selectedCategoryIndex == 0,
                          onTap: () => vm.onCategorySelected(0),
                        ),
                        CategoryItem(
                          icon: Iconsax.shopping_bag,
                          label: AppStrings.pharmacy,
                          isSelected: vm.selectedCategoryIndex == 1,
                          onTap: () => vm.onCategorySelected(1),
                        ),
                        CategoryItem(
                          icon: Iconsax.building,
                          label: AppStrings.hospital,
                          isSelected: vm.selectedCategoryIndex == 2,
                          onTap: () => vm.onCategorySelected(2),
                        ),
                        CategoryItem(
                          icon: Iconsax.car,
                          label: AppStrings.ambulance,
                          isSelected: vm.selectedCategoryIndex == 3,
                          onTap: () => vm.onCategorySelected(3),
                        ),
                      ],
                    ),
                  ),
                ),

                 SliverToBoxAdapter(
                    child: SizedBox(height:HeightManager.h20)),

                // Banner
                SliverToBoxAdapter(
                  child: Padding(
                    padding:  EdgeInsets.symmetric(
                        horizontal: AppSize.f20),
                    child: HealthBannerCard(onLearnMore: () {}),
                  ),
                ),

                 SliverToBoxAdapter(
                    child: SizedBox(height: AppSize.f20)),

                // Top Doctor Section Header
                SliverToBoxAdapter(
                  child: Padding(
                    padding:  EdgeInsets.symmetric(
                        horizontal: AppSize.f20),
                    child: SectionHeader(
                      title: AppStrings.topDoctor,
                      onSeeAll: () => context.go(AppRoutes.topDoctor),
                    ),
                  ),
                ),

                 SliverToBoxAdapter(
                    child: SizedBox(height: HeightManager.h20)),

                // Top Doctor Horizontal List
                SliverToBoxAdapter(
                  child: SizedBox(
                    height: 190,
                    child: vm.isLoading
                        ? const Center(child: CircularProgressIndicator())
                        : ListView.separated(
                            scrollDirection: Axis.horizontal,
                            padding:  EdgeInsets.symmetric(
                                horizontal: AppSize.f20),
                            itemCount: vm.topDoctors.length,
                            separatorBuilder: (_, __) =>
                                 SizedBox(width: AppSize.f20),
                            itemBuilder: (context, i) => DoctorSmallCard(
                              doctor: vm.topDoctors[i],
                              onTap: () {},
                            ),
                          ),
                  ),
                ),

                 SliverToBoxAdapter(
                    child: SizedBox(height: AppSize.f20)),

                // Health Article Section Header
                SliverToBoxAdapter(
                  child: Padding(
                    padding:  EdgeInsets.symmetric(
                        horizontal: AppSize.f20),
                    child: SectionHeader(
                      title: AppStrings.healthArticle,
                      onSeeAll: () {},
                    ),
                  ),
                ),

                 SliverToBoxAdapter(
                    child: SizedBox(height: AppSize.f20)),

                // Articles
                if (vm.isLoading)
                  const SliverToBoxAdapter(
                    child: Center(child: CircularProgressIndicator()),
                  )
                else
                  SliverPadding(
                    padding:  EdgeInsets.fromLTRB(
                        AppSize.f20    ,               0,
                        AppSize.f20,
                        AppSize.f20
                    ),
                    sliver: SliverList(
                      delegate: SliverChildBuilderDelegate(
                        (context, i) => ArticleCard(
                          article: vm.articles[i],
                          onTap: () {},
                          onBookmark: () {},
                        ),
                        childCount: vm.articles.length,
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}
