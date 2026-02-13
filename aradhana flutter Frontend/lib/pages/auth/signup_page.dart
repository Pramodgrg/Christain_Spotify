import 'package:aradhana/components/custom_textfield.dart';
import 'package:aradhana/components/my_button.dart';
import 'package:aradhana/pages/Terms_and_privacy_plicy/privacy_policy.dart';
import 'package:aradhana/pages/Terms_and_privacy_plicy/terms.dart';
import 'package:aradhana/pages/auth/login_page.dart';
import 'package:aradhana/widgets/applogo.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  // Text editing controllers
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmpasswordController =
      TextEditingController();

  // Obscure password
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  // Checkbox state
  bool _agreeToTerms = false;

  // Sign up function
  void signUserUp() {
    FocusScope.of(context).unfocus(); // Close keyboard

    final email = emailController.text.trim();
    final password = passwordController.text;
    final confirmPassword = confirmpasswordController.text;

    if (email.isEmpty || password.isEmpty || confirmPassword.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill in all fields')),
      );
      return;
    }

    if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter a valid email address'),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    if (password != confirmPassword) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Passwords do not match'),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    if (!_agreeToTerms) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Please agree to the Terms of Service and Privacy Policy',
          ),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    // Navigate to HomePage after successful validation (replace LoginPage with your HomePage)
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => const LoginPage(),
      ), // Change to HomePage if needed
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    return GestureDetector(
      onTap: () {
        FocusScope.of(
          context,
        ).unfocus(); // Dismiss keyboard when tapping outside
      },
      child: Container(
        child: Scaffold(
          appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0),
          body: SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    // Applogo
                    Applogo(height: 150, width: 150),

                    // Welcome Text
                    Text(
                      "Sign Up to Aradhana",
                      style: GoogleFonts.rubik(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: isDarkMode ? Colors.white : Colors.black,
                      ),
                    ),
                    const SizedBox(height: 40),

                    // Input Field for Full Name
                    CustomTextfield(
                      controller: nameController,
                      labelText: 'Full Name',
                      obscureText: false,
                    ),
                    const SizedBox(height: 15),

                    // Email textfield
                    CustomTextfield(
                      controller: emailController,
                      labelText: 'Email',
                      obscureText: false,
                    ),
                    const SizedBox(height: 15),

                    // Password textfield
                    CustomTextfield(
                      controller: passwordController,

                      labelText: 'Password',
                      obscureText: _obscurePassword,
                      suffixIcon: IconButton(
                        icon: Icon(
                          _obscurePassword
                              ? Icons.visibility_off
                              : Icons.visibility,
                        ),
                        onPressed: () {
                          setState(() {
                            _obscurePassword = !_obscurePassword;
                          });
                        },
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Confirm Password textfield
                    CustomTextfield(
                      controller: confirmpasswordController,

                      labelText: 'Confirm Password',
                      obscureText: _obscureConfirmPassword,
                      suffixIcon: IconButton(
                        icon: Icon(
                          _obscureConfirmPassword
                              ? Icons.visibility_off
                              : Icons.visibility,
                        ),
                        onPressed: () {
                          setState(() {
                            _obscureConfirmPassword = !_obscureConfirmPassword;
                          });
                        },
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Terms and Conditions Checkbox
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: Row(
                        crossAxisAlignment:
                            CrossAxisAlignment.start, // Align items at the top
                        children: [
                          Checkbox(
                            value: _agreeToTerms,
                            onChanged: (value) {
                              setState(() {
                                _agreeToTerms = value!;
                              });
                            },
                          ),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Wrap(
                                  crossAxisAlignment: WrapCrossAlignment.center,
                                  children: [
                                    Text(
                                      'I agree with the ',
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyLarge
                                          ?.copyWith(
                                            color: isDarkMode
                                                ? Colors.white70
                                                : Colors.black54,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 15,
                                          ),
                                    ),
                                    GestureDetector(
                                      onTap: () {
                                        // Navigate to Terms of Service

                                        Navigator.of(context).push(
                                          MaterialPageRoute(
                                            builder: (context) =>
                                                const TermsofService(),
                                          ),
                                        );
                                      },
                                      child: const Text(
                                        'Terms of Service',
                                        style: TextStyle(
                                          color: Color.fromARGB(
                                            255,
                                            23,
                                            148,
                                            7,
                                          ),
                                          fontWeight: FontWeight.bold,
                                          fontSize: 15,
                                        ),
                                      ),
                                    ),
                                    Text(
                                      ' and ',
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyLarge
                                          ?.copyWith(
                                            color: isDarkMode
                                                ? Colors.white70
                                                : Colors.black54,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 15,
                                          ),
                                    ),
                                    GestureDetector(
                                      onTap: () {
                                        // Navigate to Privacy Policy
                                        Navigator.of(context).push(
                                          MaterialPageRoute(
                                            builder: (context) =>
                                                const PrivacyPolicy(),
                                          ),
                                        );
                                      },
                                      child: const Text(
                                        'Privacy Policy',
                                        style: TextStyle(
                                          color: Color.fromARGB(
                                            255,
                                            23,
                                            148,
                                            7,
                                          ),
                                          fontWeight: FontWeight.bold,
                                          fontSize: 15,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 25),

                    // Sign Up Button
                    MyButton(text: "Sign Up", onTap: signUserUp),
                    const SizedBox(height: 30),

                    // Already have an account? Log In link
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Have an account?',
                          style: Theme.of(context).textTheme.bodyLarge
                              ?.copyWith(
                                color: isDarkMode
                                    ? Colors.white70
                                    : Colors.black54,
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                              ),
                        ),
                        const SizedBox(width: 6),
                        GestureDetector(
                          onTap: () {
                            Navigator.pushAndRemoveUntil(
                              context,
                              MaterialPageRoute(
                                builder: (context) => LoginPage(),
                              ),
                              (route) => false,
                            );
                          },
                          child: const Text(
                            'Log In',
                            style: TextStyle(
                              color: Color.fromARGB(255, 23, 148, 7),
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
