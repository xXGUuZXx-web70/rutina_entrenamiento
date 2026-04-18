import 'package:flutter/material.dart';
import '../models/ejercicio_model.dart';
import '../utils/app_colors.dart';

class EjercicioCard extends StatelessWidget {
  final Ejercicio ejercicio;

  const EjercicioCard({
    Key? key,
    required this.ejercicio,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.5),
            blurRadius: 15,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // 🖼️ ÁREA DEL GIF
          Expanded(
            flex: 3,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(10), // Un pequeño margen interno
              decoration: const BoxDecoration(
                // Opcional: un fondo un poco más claro para que el GIF resalte
                color: Colors.white, 
                borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
              ),
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                child: Image.asset(
                  ejercicio.gifPath,
                  // CAMBIO CLAVE: Usa contain para que se ajuste sin estirarse
                  fit: BoxFit.contain, 
                  errorBuilder: (context, error, stackTrace) {
                    return const Center(
                      child: Icon(Icons.broken_image, size: 80, color: Colors.grey),
                    );
                  },
                ),
              ),
            ),
          ),
          
          // 📝 TEXTO
          Expanded(
            flex: 2,
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    ejercicio.titulo,
                    textAlign: TextAlign.center, // Centrado por si acaso
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textMain,
                      letterSpacing: 1.1,
                    ),
                  ),
                  const SizedBox(height: 15),
                  Text(
                    ejercicio.descripcion,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 18,
                      color: AppColors.textSecondary,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}