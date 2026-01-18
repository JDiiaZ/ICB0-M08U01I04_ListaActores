import 'package:flutter/material.dart';
import 'package:movies/api/api.dart';
import 'package:movies/models/actor_model.dart';
import 'package:movies/screens/details_actor.dart';
import 'package:get/get.dart';

class ActorItem extends StatelessWidget {
  //El widget recibe el actor y su posición en la lista
  final Actor actor;
  final int index;

  const ActorItem({
    super.key,
    required this.actor,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // Navegación usando GetX
        Get.to(() => DetailsActor(actor: actor));
      },
      child: Stack(
        children: [
          //La imagen del actor con bordes redondeados
          Container(
            margin: const EdgeInsets.only(left: 12),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.network(
                //Unimos la URL base de imágenes con la ruta del perfil del actor
                Api.imageBaseUrl + actor.profilePath,
                fit: BoxFit.cover,
                height: 250,
                width: 180,
                //Si no hay imagen se pone Gris
                errorBuilder: (context, error, stackTrace) => Container(
                  height: 250,
                  width: 180,
                  color: Colors.grey,
                  child: const Icon(Icons.person, size: 50),
                ),
              ),
            ),
          ),
          //El número de posición
          Positioned(
            bottom: 0,
            left: 0,
            child: Text(
              index.toString(),
              style: TextStyle(
                fontSize: 80,
                fontWeight: FontWeight.w800,
                color: const Color(0xFF24293E),
                //Contorno del número
                shadows: [
                  Shadow(
                    offset: const Offset(-1.5, -1.5),
                    color: Colors.blueAccent.withOpacity(0.5),
                  ),
                ],
              ),
            ),
          ),
          //Nombre del actor sobre la imagen
          Positioned(
            bottom: 20,
            left: 40,
            right: 10,
            child: Text(
              actor.name,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 14,
                backgroundColor: Colors.black26,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
