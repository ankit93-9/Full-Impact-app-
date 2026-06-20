import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../utils/app_images.dart';
import 'login_option_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() =>
      _OnboardingScreenState();
}

class _OnboardingScreenState
    extends State<OnboardingScreen> {
  final PageController _pageController =
      PageController();

  int currentPage = 0;

  final List<Map<String, dynamic>> onboardingData = [
    {
      "image": AppImages.mail,
      "title": "Manage Your Account Securely",
      "description":
          "Access your account anytime and stay informed with real-time updates.",
      "points": [
        "Outstanding Balances",
        "Recent Activity",
        "Account Notifications",
      ]
    },
    {
      "image": AppImages.mail,
      "title": "Flexible Payment Solutions",
      "description":
          "Make payments securely and manage arrangements that work for you.",
      "points": [
        "Online Payments",
        "Payment Plans",
        "Receipts & Statements",
      ]
    },
    {
      "image": AppImages.mail,
      "title": "Support Every Step of the Way",
      "description":
          "Get help when you need it through our secure portal.",
      "points": [
        "Query Centre",
        "Document Upload",
        "Request Tracking",
      ]
    },
  ];

  void nextPage() {
    if (currentPage < onboardingData.length - 1) {
      _pageController.nextPage(
        duration:
            const Duration(milliseconds: 350),
        curve: Curves.easeInOut,
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) =>
              const  LoginScreen (),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
              color: const Color(0xFF020B1D)
                  .withOpacity(.15),
            ),
          ),

          SafeArea(
            child: PageView.builder(
              controller: _pageController,
              itemCount: onboardingData.length,
              onPageChanged: (value) {
                setState(() {
                  currentPage = value;
                });
              },
              itemBuilder: (context, index) {
                final data =
                    onboardingData[index];

                return Column(
                  children: [
                    const SizedBox(
                        height: 120),

                    /// Top Image
                    Image.asset(
                      data["image"],
                      width: 100,
                      height: 100,
                    ),

                    const SizedBox(
                        height: 40),

                    /// Card
                    Container(
                      width: 280,
                      padding:
                          const EdgeInsets
                              .symmetric(
                        horizontal: 18,
                        vertical: 18,
                      ),
                      decoration:
                          BoxDecoration(
                        color:
                            const Color(
                              0xFF071223,
                            ).withOpacity(
                              .40,
                            ),
                        borderRadius:
                            BorderRadius
                                .circular(
                          12,
                        ),
                        border:
                            Border.all(
                          color: Colors
                              .white
                              .withOpacity(
                            .15,
                          ),
                        ),
                      ),
                      child: Column(
                        mainAxisSize:
                            MainAxisSize
                                .min,
                        crossAxisAlignment:
                            CrossAxisAlignment
                                .start,
                        children: [
                          Text(
                            data["title"],
                            style:
                                GoogleFonts
                                    .poppins(
                              color:
                                  Colors
                                      .white,
                              fontSize:
                                  16,
                              fontWeight:
                                  FontWeight
                                      .w600,
                            ),
                          ),

                          const SizedBox(
                              height:
                                  10),

                          Text(
                            data[
                                "description"],
                            style:
                                GoogleFonts
                                    .poppins(
                              color: Colors
                                  .white70,
                              fontSize:
                                  12,
                              height:
                                  1.5,
                            ),
                          ),

                          const SizedBox(
                              height:
                                  12),

                          ...(data["points"]
                                  as List<
                                      String>)
                              .map(
                            (
                              point,
                            ) =>
                                Padding(
                              padding:
                                  const EdgeInsets
                                      .only(
                                bottom:
                                    6,
                              ),
                              child:
                                  Row(
                                children: [
                                  Text(
                                    "✓",
                                    style:
                                        GoogleFonts.poppins(
                                      color:
                                          Colors.white,
                                      fontSize:
                                          12,
                                    ),
                                  ),
                                  const SizedBox(
                                      width:
                                          6),
                                  Expanded(
                                    child:
                                        Text(
                                      point,
                                      style:
                                          GoogleFonts.poppins(
                                        color:
                                            Colors.white,
                                        fontSize:
                                            12,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(
                        height: 16),

                    /// Indicator
                    Row(
                      mainAxisAlignment:
                          MainAxisAlignment
                              .center,
                      children:
                          List.generate(
                        onboardingData
                            .length,
                        (i) =>
                            AnimatedContainer(
                          duration:
                              const Duration(
                            milliseconds:
                                250,
                          ),
                          margin:
                              const EdgeInsets
                                  .symmetric(
                            horizontal:
                                2,
                          ),
                          width:
                              currentPage ==
                                      i
                                  ? 10
                                  : 3,
                          height: 3,
                          decoration:
                              BoxDecoration(
                            color: currentPage ==
                                    i
                                ? const Color(
                                    0xFFF4C542)
                                : Colors
                                    .white24,
                            borderRadius:
                                BorderRadius.circular(
                                    10),
                          ),
                        ),
                      ),
                    ),

                    const Spacer(),

                    /// Bottom Buttons
                    Padding(
                      padding:
                          const EdgeInsets
                              .symmetric(
                        horizontal:
                            34,
                        vertical:
                            24,
                      ),
                      child: SizedBox(
                        width: 292,
                        child: Row(
                          mainAxisAlignment:
                              MainAxisAlignment
                                  .spaceBetween,
                          children: [
                            _smallButton(
                              text: "Skip",
                              onTap: () {
                                Navigator
                                    .pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                    builder:
                                        (_) =>
                                            const LoginScreen(),
                                  ),
                                );
                              },
                            ),

                            _smallButton(
                              text: currentPage ==
                                      onboardingData
                                              .length -
                                          1
                                  ? "Get Started"
                                  : "Next ›",
                              onTap:
                                  nextPage,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _smallButton({
    required String text,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        constraints:
            const BoxConstraints(
          minWidth: 56,
          minHeight: 24,
        ),
        padding:
            const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 4,
        ),
        decoration: BoxDecoration(
          color: Colors.black
              .withOpacity(.25),
          borderRadius:
              BorderRadius.circular(
            30,
          ),
          border: Border.all(
            color: Colors.white
                .withOpacity(.15),
          ),
        ),
        child: Center(
          child: Text(
            text,
            style:
                GoogleFonts.poppins(
              color: Colors.white,
              fontSize: 11,
              fontWeight:
                  FontWeight.w400,
            ),
          ),
        ),
      ),
    );
  }
}