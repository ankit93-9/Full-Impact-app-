import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../utils/app_images.dart';
import 'forgot_password_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool obscurePassword = true;
  bool keepSignedIn = false;

  final TextEditingController emailController =
      TextEditingController();

  final TextEditingController passwordController =
      TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: Stack(
        children: [
          /// Background
          Positioned.fill(
            child: Image.asset(
              AppImages.background,
              fit: BoxFit.cover,
            ),
          ),

          /// Overlay
          Positioned.fill(
            child: Container(
              color: const Color(0xFF020B1D).withOpacity(.20),
            ),
          ),

          SafeArea(
            child: Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  const SizedBox(height: 20),

                  /// Logo
                  Image.asset(
                    AppImages.log,
                    width: 220,
                    fit: BoxFit.contain,
                  ),

                  const SizedBox(height: 60),

                  /// Main Content
                  Expanded(
                    child: SingleChildScrollView(
                      child: Container(
                        width: double.infinity,
                        padding:
                            const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: const Color(0xFF071223)
                              .withOpacity(.45),
                          borderRadius:
                              BorderRadius.circular(16),
                          border: Border.all(
                            color: Colors.white24,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,
                          children: [
                            Center(
                              child: Text(
                                "Sign in to your account",
                                style:
                                    GoogleFonts.poppins(
                                  color: Colors.white,
                                  fontSize: 20,
                                  fontWeight:
                                      FontWeight.w600,
                                ),
                              ),
                            ),

                            const SizedBox(height: 6),

                            Center(
                              child: Text(
                                "Enter your credentials below to continue",
                                textAlign:
                                    TextAlign.center,
                                style:
                                    GoogleFonts.poppins(
                                  color:
                                      Colors.white70,
                                  fontSize: 13,
                                ),
                              ),
                            ),

                            const SizedBox(height: 25),

                            Text(
                              "Email Address",
                              style:
                                  GoogleFonts.poppins(
                                color: Colors.white,
                                fontSize: 14,
                              ),
                            ),

                            const SizedBox(height: 8),

                            TextField(
                              controller:
                                  emailController,
                              style: const TextStyle(
                                color: Colors.white,
                              ),
                              decoration:
                                  InputDecoration(
                                hintText:
                                    "Enter your email",
                                hintStyle:
                                    GoogleFonts.poppins(
                                  color:
                                      Colors.white38,
                                ),
                                filled: true,
                                fillColor:
                                    Colors.white10,
                                border:
                                    OutlineInputBorder(
                                  borderRadius:
                                      BorderRadius
                                          .circular(
                                              10),
                                ),
                                enabledBorder:
                                    OutlineInputBorder(
                                  borderRadius:
                                      BorderRadius
                                          .circular(
                                              10),
                                  borderSide:
                                      const BorderSide(
                                    color: Color(
                                        0xFFF8E58E),
                                  ),
                                ),
                              ),
                            ),

                            const SizedBox(height: 18),

                            Text(
                              "Password",
                              style:
                                  GoogleFonts.poppins(
                                color: Colors.white,
                                fontSize: 14,
                              ),
                            ),

                            const SizedBox(height: 8),

                            TextField(
                              controller:
                                  passwordController,
                              obscureText:
                                  obscurePassword,
                              style: const TextStyle(
                                color: Colors.white,
                              ),
                              decoration:
                                  InputDecoration(
                                hintText:
                                    "Enter your password",
                                hintStyle:
                                    GoogleFonts.poppins(
                                  color:
                                      Colors.white38,
                                ),
                                filled: true,
                                fillColor:
                                    Colors.white10,
                                border:
                                    OutlineInputBorder(
                                  borderRadius:
                                      BorderRadius
                                          .circular(
                                              10),
                                ),
                                suffixIcon:
                                    IconButton(
                                  icon: Icon(
                                    obscurePassword
                                        ? Icons
                                            .visibility
                                        : Icons
                                            .visibility_off,
                                    color: Colors
                                        .white70,
                                  ),
                                  onPressed: () {
                                    setState(() {
                                      obscurePassword =
                                          !obscurePassword;
                                    });
                                  },
                                ),
                              ),
                            ),

                            const SizedBox(height: 15),

                            Row(
                              children: [
                                Checkbox(
                                  value:
                                      keepSignedIn,
                                  onChanged:
                                      (value) {
                                    setState(() {
                                      keepSignedIn =
                                          value ??
                                              false;
                                    });
                                  },
                                ),

                                Expanded(
                                  child: Text(
                                    "Keep me signed in",
                                    style:
                                        GoogleFonts
                                            .poppins(
                                      color: const Color.fromARGB(179, 255, 249, 249),
                                      fontSize: 12,
                                    ),
                                  ),
                                ),

                                GestureDetector(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) =>
                                            const ForgotPasswordScreen(),
                                      ),
                                    );
                                  },
                                  child: Text(
                                    "Forgot Password?",
                                    style:
                                        GoogleFonts
                                            .poppins(
                                      color: Colors
                                          .white,
                                      fontSize: 12,
                                      decoration:
                                          TextDecoration
                                              .underline,
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 20),

                            SizedBox(
                              width:
                                  double.infinity,
                              height: 50,
                              child:
                                  ElevatedButton(
                                onPressed: () {},
                                style:
                                    ElevatedButton
                                        .styleFrom(
                                  backgroundColor:
                                      const Color(
                                          0xFF1DB954),
                                  shape:
                                      RoundedRectangleBorder(
                                    borderRadius:
                                        BorderRadius
                                            .circular(
                                                10),
                                  ),
                                ),
                                child: Text(
                                  "Sign In",
                                  style:
                                      GoogleFonts
                                          .poppins(
                                    color:
                                        Colors.white,
                                    fontSize: 16,
                                    fontWeight:
                                        FontWeight
                                            .w600,
                                  ),
                                ),
                              ),
                            ),

                            const SizedBox(height: 20),

                            Center(
                              child: Text(
                                "By signing in you agree to our",
                                style:
                                    GoogleFonts.poppins(
                                  color:
                                      Colors.white70,
                                  fontSize: 11,
                                ),
                              ),
                            ),

                            const SizedBox(height: 4),

                            Center(
                              child:
                                  GestureDetector(
                                onTap: () {},
                                child: Text(
                                  "Terms of Service & Privacy Policy",
                                  style:
                                      GoogleFonts
                                          .poppins(
                                    color:
                                        Colors.white,
                                    fontSize: 11,
                                    decoration:
                                        TextDecoration
                                            .underline,
                                  ),
                                ),
                              ),
                            ),

                            const SizedBox(height: 8),

                            
                          ],
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    "© 2026 Full Impact Ireland. All rights reserved.",
                    style: GoogleFonts.poppins(
                      color: Colors.white70,
                      fontSize: 11,
                    ),
                  ),

                  const SizedBox(height: 10),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}