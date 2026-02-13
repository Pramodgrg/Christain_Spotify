import 'package:aradhana/widgets/applogo.dart';
import 'package:flutter/material.dart';

class TermsofService extends StatelessWidget {
  const TermsofService({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    return Scaffold(
      appBar: AppBar(elevation: 0, backgroundColor: Colors.transparent),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //App logo
              Center(child: Applogo(height: 150, width: 150)),
              const SizedBox(height: 20),
              // Title
              Text(
                "Terms of Service",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: isDarkMode ? Colors.white : Colors.black,
                ),
              ),
              SizedBox(height: 20),
              Text(
                "Welcome to our app! By using our services, you agree to the following terms and conditions.",
                style: TextStyle(
                  fontSize: 15,
                  color: isDarkMode ? Colors.white70 : Colors.black87,
                ),
              ),
              // Add more terms and conditions here
            ],
          ),
        ),
      ),
    );
  }
}
