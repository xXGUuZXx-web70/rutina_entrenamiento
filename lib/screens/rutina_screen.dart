import 'package:flutter/material.dart';
import '../models/ejercicio_model.dart';
import '../utils/app_colors.dart';
import '../widgets/ejercicio_card.dart';

class RutinaScreen extends StatefulWidget {
  @override
  _RutinaScreenState createState() => _RutinaScreenState();
}

class _RutinaScreenState extends State<RutinaScreen> {
  final PageController _controller = PageController();
  int currentPage = 0;

  final List<Ejercicio> ejercicios = [
    Ejercicio(
      titulo: "Calentamiento",
      descripcion: "Realiza movimientos suaves por 30 segundos",
      gifPath: "assets/images/calentamiento.gif",
    ),
    Ejercicio(
      titulo: "Jumping Jacks",
      descripcion: "Haz 20 repeticiones",
      gifPath: "assets/images/jumping.gif",
    ),
    Ejercicio(
      titulo: "Sentadillas",
      descripcion: "Haz 15 repeticiones",
      gifPath: "assets/images/sentadillas.gif",
    ),
    Ejercicio(
      titulo: "Plancha",
      descripcion: "Mantén por 30 segundos",
      gifPath: "assets/images/plancha.gif",
    ),
    Ejercicio(
      titulo: "Abdominales",
      descripcion: "Haz 20 repeticiones",
      gifPath: "assets/images/abdonminales.gif",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    double progreso = (currentPage + 1) / ejercicios.length;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text(
          "Rutina de Hoy",
          style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.textMain),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppColors.textMain),
      ),
      body: Column(
        children: [
          // 🔹 Progress Bar
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  "${currentPage + 1}/${ejercicios.length}",
                  style: const TextStyle(
                    color: AppColors.primary,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(
                    value: progreso,
                    minHeight: 12,
                    backgroundColor: AppColors.surface,
                    valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // 🔹 PageView
          Expanded(
            child: PageView.builder(
              controller: _controller,
              itemCount: ejercicios.length,
              onPageChanged: (index) {
                setState(() {
                  currentPage = index;
                });
              },
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: EjercicioCard(ejercicio: ejercicios[index]),
                );
              },
            ),
          ),
          const SizedBox(height: 30),

          // 🔹 Botones
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ElevatedButton(
                  onPressed: currentPage > 0
                      ? () {
                          _controller.previousPage(
                            duration: const Duration(milliseconds: 400),
                            curve: Curves.easeOutCubic,
                          );
                        }
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.buttonDark,
                    disabledBackgroundColor: AppColors.surface,
                    foregroundColor: AppColors.textMain,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                  ),
                  child: const Text("Atrás", style: TextStyle(fontSize: 16)),
                ),
                ElevatedButton(
                  onPressed: currentPage < ejercicios.length - 1
                      ? () {
                          _controller.nextPage(
                            duration: const Duration(milliseconds: 400),
                            curve: Curves.easeOutCubic,
                          );
                        }
                      : () {
                          _showCompletionDialog();
                        },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: AppColors.textMain,
                    elevation: 8,
                    shadowColor: AppColors.primary.withOpacity(0.5),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                  ),
                  child: Text(
                    currentPage < ejercicios.length - 1 ? "Siguiente" : "Finalizar 🎉",
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  void _showCompletionDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: AppColors.surface,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: const Text(
            "¡Felicidades! 🎉",
            textAlign: TextAlign.center,
            style: TextStyle(color: AppColors.textMain, fontWeight: FontWeight.bold),
          ),
          content: const Text(
            "Has completado la rutina de hoy. ¡Excelente trabajo!",
            textAlign: TextAlign.center,
            style: TextStyle(color: AppColors.textSecondary, fontSize: 16),
          ),
          actionsAlignment: MainAxisAlignment.center,
          actions: [
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
              onPressed: () {
                Navigator.of(context).pop(); // Close dialog
                Navigator.of(context).pop(); // Go back to Home
              },
              child: const Text(
                "Volver al Perfil",
                style: TextStyle(color: AppColors.textMain, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        );
      },
    );
  }
}
