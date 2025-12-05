import 'package:flutter/material.dart';
import 'histoire_page.dart';
import 'page_personalites.dart';
import 'quiz_page.dart';

class PageDaccueil extends StatelessWidget {
  const PageDaccueil({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text(
          "PAGE D'ACCUEIL",
          style: TextStyle(color: Colors.black),
        ),
        centerTitle: true,
      ),

      body: Stack(
        children: [
          
          Positioned.fill(
            child: Image.asset(
              'assets/images/page_dacceuil.png',
              fit: BoxFit.cover,
            ),
          ),

          
          Positioned.fill(
            child: SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const SizedBox(height: 80),

                    const Text(
                      "LA CULTURE\nFRANCO-ONTARIENNE",
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        height: 1.3,
                      ),
                      textAlign: TextAlign.center,
                    ),

                    const SizedBox(height: 30),

                    const Text(
                      "Découvrez l’histoire, les œuvres et les disciplines\n"
                      "qui font la richesse de la francophonie en Ontario",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 17,
                        color: Colors.white,
                        height: 1.3,
                      ),
                    ),

                    const SizedBox(height: 40),

                    _buildGreenButton(
                      title: "HISTOIRE",
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const HistoirePage(),
                          ),
                        );
                      },
                    ),

                    const SizedBox(height: 20),

                    _buildGreenButton(
                      title: "PERSONALITES",
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const PagePersonalites(),
                          ),
                        );
                      },
                    ),

                    const SizedBox(height: 20),

                    _buildGreenButton(
                      title: "QUIZ",
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const QuizPage(),
                          ),
                        );
                      },
                    ),

                    const SizedBox(height: 40),

                    
                    Center(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 40,
                            vertical: 12,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        onPressed: () => Navigator.pop(context),
                        child: const Text(
                          "Retour",
                          style: TextStyle(color: Colors.black, fontSize: 16),
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ---- Widget bouton vert réutilisable ----
  Widget _buildGreenButton({
    required String title,
    required VoidCallback onPressed,
  }) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF2B8A3E),
          padding: const EdgeInsets.symmetric(vertical: 15),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
        onPressed: onPressed,
        child: Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
