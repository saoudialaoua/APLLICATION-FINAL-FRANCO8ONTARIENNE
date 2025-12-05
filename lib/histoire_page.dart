import 'package:flutter/material.dart';

class HistoirePage extends StatelessWidget {
  const HistoirePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "histoire du drapeau",
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
      ),

      body: Stack(
        children: [
          
          Positioned.fill(
            child: Image.asset('assets/images/histoire.png', fit: BoxFit.cover),
          ),

        
          Positioned.fill(
            child: SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 40),

                    const Text(
                      "histoire du drapeau\nfranco-ontarien",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        height: 1.2,
                      ),
                    ),

                    const SizedBox(height: 20),

                    
                    const Text(
                      "Créé en 1975 par deux étudiants de l’Université Laurentienne, "
                      "le drapeau franco-ontarien est devenu un symbole important de "
                      "la présence francophone en Ontario. Ses couleurs, le vert et le blanc, "
                      "représentent les saisons : le vert pour l’été et l’espoir, et le blanc "
                      "pour l’hiver et la paix. On y trouve aussi deux symboles forts : "
                      "la fleur de lys, pour la francophonie, et le trillium, emblème officiel "
                      "de l’Ontario.\n\n"
                      "Adopté officiellement par la province en 2001, ce drapeau célèbre "
                      "l’identité, la culture et la fierté des Franco-Ontariens et "
                      "des Franco-Ontariennes. Il est aujourd’hui affiché lors de nombreux "
                      "événements et joue un rôle essentiel dans la promotion de la communauté "
                      "francophone à travers la province.",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        height: 1.4,
                      ),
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
}
