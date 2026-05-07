import 'package:flutter/material.dart';
import 'app_routes.dart';



class RouteManager {
  RouteManager._();


  static const String initialRoute = AppRoutes.main;


  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {

      case AppRoutes.main:
        return _build(
          settings,
          const Scaffold(body: Center(child: Text('AppNavigationBar()'))),
        );

      case AppRoutes.home:
        return _build(
          settings,
          const Scaffold(body: Center(child: Text('Home Screen'))),
        );

      case AppRoutes.topDoctor:
        return _build(
          settings,
          const Scaffold(body: Center(child: Text('Top Doctor Screen'))),
        );

      case AppRoutes.doctorDetail:

        return _build(
          settings,
          const Scaffold(body: Center(child: Text('Doctor Detail Screen'))),
        );

      case AppRoutes.profile:
        return _build(
          settings,
          const Scaffold(body: Center(child: Text('Profile Screen'))),
        );

      case AppRoutes.mySaved:
        return _build(
          settings,
          const Scaffold(body: Center(child: Text('My Saved Screen'))),
        );

      case AppRoutes.appointment:
        return _build(
          settings,
          const Scaffold(body: Center(child: Text('Appointment Screen'))),
        );

      case AppRoutes.paymentMethod:
        return _build(
          settings,
          const Scaffold(body: Center(child: Text('Payment Method Screen'))),
        );

      case AppRoutes.faqs:
        return _build(
          settings,
          const Scaffold(body: Center(child: Text('FAQs Screen'))),
        );

      case AppRoutes.nearestPharmacy:
        return _build(
          settings,
          const Scaffold(body: Center(child: Text('Nearest Pharmacy Screen'))),
        );

      case AppRoutes.healthArticle:
        return _build(
          settings,
          const Scaffold(body: Center(child: Text('Health Article Screen'))),
        );

      case AppRoutes.chat:
        return _build(
          settings,
          const Scaffold(body: Center(child: Text('Chat Screen'))),
        );

      case AppRoutes.calendar:
        return _build(
          settings,
          const Scaffold(body: Center(child: Text('Calendar Screen'))),
        );

      default:
        return _build(
          settings,
          const Scaffold(body: Center(child: Text('404 — Page Not Found'))),
        );
    }
  }


  static MaterialPageRoute _build(RouteSettings settings, Widget page) {
    return MaterialPageRoute(builder: (_) => page, settings: settings);
  }
}
