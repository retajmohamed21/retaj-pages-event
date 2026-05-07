import 'package:flutter/material.dart';
import 'package:medilink_flutter/core/routes/app_routes.dart';
import 'package:provider/provider.dart';


import 'data/repositories/doctor_repository.dart';
import 'data/repositories/user_repository.dart';
import 'data/repositories/article_repository.dart';
import 'viewmodels/home_viewmodel.dart';
import 'viewmodels/doctor_viewmodel.dart';
import 'viewmodels/profile_viewmodel.dart';

void main() {
  runApp(const MediLinkApp());
}

class MediLinkApp extends StatelessWidget {
  const MediLinkApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Instantiate repositories once
    final doctorRepo = DoctorRepository();
    final userRepo = UserRepository();
    final articleRepo = ArticleRepository();

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => HomeViewModel(
            doctorRepository: doctorRepo,
            articleRepository: articleRepo,
          ),
        ),
        ChangeNotifierProvider(
          create: (_) => DoctorViewModel(doctorRepository: doctorRepo),
        ),
        ChangeNotifierProvider(
          create: (_) => ProfileViewModel(userRepository: userRepo),
        ),
      ],
      child: MaterialApp.router(
        routerConfig: RouterConfig(routerDelegate: AppRoutes.topDoctor),
      )
    );
  }
}
