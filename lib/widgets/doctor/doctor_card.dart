import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:iconsax/iconsax.dart';
import '../../core/constants/app_colors.dart';

import '../../core/constants/app_size.dart';
import '../../core/constants/height_manager.dart';
import '../../data/models/doctor_model.dart';

class DoctorListCard extends StatelessWidget {
  final DoctorModel doctor;
  final VoidCallback? onTap;

  const DoctorListCard({
    super.key,
    required this.doctor,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(bottom: AppSize.f20),
        padding:  EdgeInsets.all(AppSize.f20),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(AppSize.f20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            // Doctor Image
            ClipRRect(
              borderRadius: BorderRadius.circular(AppSize.f20),
              child: CachedNetworkImage(
                imageUrl: doctor.imageUrl,
                width: AppSize.f20,
                height: AppSize.f20,
                fit: BoxFit.cover,
                placeholder: (_, __) => Container(
                  width: AppSize.f20,
                  height: AppSize.f20,
                  color: AppColors.primaryLight,
                  child: const Icon(Iconsax.user, color: AppColors.primary),
                ),
                errorWidget: (_, __, ___) => Container(
                  width:AppSize.f20,
                  height: AppSize.f20,
                  color: AppColors.primaryLight,
                  child: const Icon(Iconsax.user, color: AppColors.primary),
                ),
              ),
            ),

             SizedBox(width: AppSize.f20),

            // Doctor Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    doctor.name,
                    style: textTheme.titleMedium,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    doctor.specialty,
                    style: textTheme.bodyMedium,
                  ),
                   SizedBox(height: HeightManager.h10),
                  Row(
                    children: [
                       Icon(
                        Icons.star_rounded,
                        size: 16,
                        color: AppColors.warning,
                         //todo make color yello
                      ),
                      const SizedBox(width: 4),
                      Text(
                        doctor.rating.toString(),
                        style: textTheme.bodySmall?.copyWith(
                          color: AppColors.textPrimary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                       SizedBox(width: AppSize.f20),
                      Icon(
                        Iconsax.location,
                        size: 13,
                        color: AppColors.white,
                      ),
                      const SizedBox(width: 2),
                      Text(
                        doctor.distanceLabel,
                        style: textTheme.bodySmall,
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Arrow
            const Icon(
              Icons.arrow_forward_ios_rounded,
              size: 16,
              color: AppColors.white,
            ),
          ],
        ),
      ),
    );
  }
}

class DoctorSmallCard extends StatelessWidget {
  final DoctorModel doctor;
  final VoidCallback? onTap;

  const DoctorSmallCard({
    super.key,
    required this.doctor,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 110,
        padding:  EdgeInsets.all(AppSize.f20),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(AppSize.f20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(AppSize.f20),
              child: CachedNetworkImage(
                imageUrl: doctor.imageUrl,
                width: double.infinity,
                height: 80,
                fit: BoxFit.cover,
                placeholder: (_, __) => Container(
                  height: 80,
                  color: AppColors.primaryLight,
                  child: const Icon(Iconsax.user, color: AppColors.primary),
                ),
                errorWidget: (_, __, ___) => Container(
                  height: 80,
                  color: AppColors.primaryLight,
                  child: const Icon(Iconsax.user, color: AppColors.primary),
                ),
              ),
            ),

             SizedBox(height: AppSize.f20),
            Text(
              doctor.name,
              style: textTheme.bodySmall?.copyWith(
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            Text(
              doctor.specialty,
              style: textTheme.labelMedium,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                 Icon(Icons.star_rounded, size: 11, color: AppColors.warning),
                const SizedBox(width: 2),
                Text(
                  doctor.rating.toString(),
                  style: textTheme.labelMedium?.copyWith(
                    color: AppColors.textPrimary,
                  ),
                ),
              ],
            ),
            Text(
              doctor.distanceLabel,
              style: textTheme.labelMedium,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
