import 'package:flutter/material.dart';
import 'package:movies/api/api.dart';
import 'package:movies/api/api_service.dart';
import 'package:movies/models/actor_model.dart';

//Clase nueva.
class DetailsActor extends StatelessWidget {
  final Actor actor;

  //Recibimos el objeto 'actor' desde la pantalla anterior (Home o Search)
  const DetailsActor({super.key, required this.actor});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF24293E),
      appBar: AppBar(
        title: const Text('Actor Details'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //Sección de la imagen principal del actor.
            Container(
              height: 450,
              width: double.infinity,
              decoration: BoxDecoration(
                image: DecorationImage(
                  //Construimos la URL usando el imageBaseUrl y el profilePath del actor
                  image: NetworkImage(Api.imageBaseUrl + actor.profilePath),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  //Nombre del actor como título principal
                  Text(
                    actor.name,
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 10),
                  //Fila para mostrar la popularidad (sustituyendo el rating de las películas)
                  Row(
                    children: [
                      const Icon(Icons.trending_up, color: Colors.blueAccent),
                      const SizedBox(width: 8),
                      Text(
                        'Popularity: ${actor.popularity.toStringAsFixed(1)}',
                        style:
                            const TextStyle(color: Colors.grey, fontSize: 16),
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),

                  //Sección dedicada a la biografía
                  const Text(
                    'Biography',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Llama a la API específicamente para traer la biografía (No viene en la lista general)
                  FutureBuilder<String>(
                    future: ApiService.getActorBiography(actor.id),
                    builder: (context, snapshot) {
                      // Mientras carga, mostramos un indicador de progreso
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(
                          child: CircularProgressIndicator(),
                        );
                      }

                      //Si el actor no tiene biografía redactada en la API.
                      return Text(
                        snapshot.data == null || snapshot.data!.isEmpty
                            ? 'No biography available for this actor.'
                            : snapshot.data!,
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.white70,
                          height: 1.5,
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
