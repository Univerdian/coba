import 'package:coba/components/button.dart';
import 'package:coba/theme/color.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class IntroPage extends StatelessWidget {
  const IntroPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: primary,
      body: Padding(
        padding: const EdgeInsets.all(25.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            const SizedBox(height: 25),

            // SHOP NAME
            Text(
              "SUSHI BRO",
              style: GoogleFonts.dmSerifDisplay(
                fontSize: 28,
                color: Colors.white,
              ),
            ),

            const SizedBox(height: 25),

            // ICON
            Padding(
              padding: const EdgeInsets.all(50.0),
              child: Image.asset(
                'assets/images/salmon_eggs.png',
                fit: BoxFit.contain,
              ),
            ),

            const SizedBox(height: 25),

            // TITLE
            Text(
              'THE TASTE JAPANESE FOOD',
              style: GoogleFonts.dmSerifDisplay(
                fontSize: 28,
                color: Colors.white,
              ),
            ),

            const SizedBox(height: 25),

            //subtitle
            Text(
              'Feel the taste of the most popular Japanese food from anywhere and anytime',
              style: TextStyle(color: Colors.white, height: 2),
            ),

            const SizedBox(height: 25),

            //button
            MyButton(
              text: "Masuk ke Menu",
              ontap: () {
                Navigator.pushNamed(context, '/menupage');
              },
            ),
          ],
        ),
      ),
    );
  }
}
