import 'package:flutter/material.dart';
import 'splash_screen.dart';
import 'get_started_screen.dart';
import 'started.dart';
import 'signup_screen.dart';
import 'signup_email.dart';
import 'signup_phone.dart';
import 'verification.dart'; // Existing route
import 'landing.dart';
import 'about_you.dart';
import 'about2.dart';
import 'location.dart'; // ** New Import **
import 'edit_location.dart';
import 'match.dart';
import 'profile.dart';
import 'bio_screen.dart';
import 'vibe_screen.dart';
import 'prompt_picker.dart';
import 'music_vibe_screen.dart';
import 'current_food.dart';
import 'favorite_media.dart';

void main() {
  runApp(const SparkleApp());
}

class SparkleApp extends StatelessWidget {
  const SparkleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sparkle App',
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/get_started': (context) => const GetStartedScreen(),
        '/started': (context) => const StartedScreen(),
        '/signup': (context) => const SignUpScreen(),
        '/signup_email': (context) => const SignUpEmail(),
        '/signup_phone': (context) => const SignUpPhoneScreen(),
        '/verification': (context) => const VerificationScreen(),
        '/landing': (context) => const LandingScreen(),
        '/about_you': (context) => AboutYouScreen(),
        '/about2': (context) => const About2Screen(),
        '/location': (context) => const LocationScreen(), // ** New Route **
        '/edit-location': (context) => const EditLocationScreen(),
        '/match-preference': (context) => const MatchPreferenceScreen(),
        '/profile': (context) => const ProfileScreen(),
        '/bio_screen': (context) => const BioScreen(),
        '/vibe_screen': (context) => const VibeScreen(),
        '/prompt_picker': (context) => const PromptPickerScreen(),
        '/music_vibe_screen.dart': (context) => const MusicVibeScreen(),
        '/current_food.dart': (context) => const CurrentFoodScreen(),
        '/favorite_media.dart': (context) => const FavoriteMediaScreen(),

      },
    );
  }
}
