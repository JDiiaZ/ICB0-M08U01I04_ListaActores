import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:movies/api/api.dart';
import 'package:movies/controllers/bottom_navigator_controller.dart';
import 'package:movies/controllers/search_controller.dart';
import 'package:movies/models/actor_model.dart'; //AÑADIDO: Import del nuevo modelo de Actor
import 'package:movies/screens/details_actor.dart'; //AÑADIDO: Import de la nueva pantalla de detalles
import 'package:movies/widgets/search_box.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  @override
  Widget build(BuildContext context) {
    final searchController = Get.find<SearchController1>();

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 34),
        child: Column(
          children: [
            // Cabecera de la pantalla
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                IconButton(
                  tooltip: 'Back to home',
                  onPressed: () =>
                      Get.find<BottomNavigatorController>().setIndex(0),
                  icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
                ),
                const Text(
                  'Search Actors', //MODIFICADO: Antes decía 'Search Movies'
                  style: TextStyle(fontWeight: FontWeight.w400, fontSize: 24),
                ),
                const Icon(Icons.info_outline, color: Colors.white),
              ],
            ),
            const SizedBox(height: 40),

            // Caja de búsqueda
            SearchBox(
              onSumbit: () {
                String search = searchController.searchController.text;
                searchController.searchController.text = '';
                searchController.search(search);
                FocusManager.instance.primaryFocus?.unfocus();
              },
            ),
            const SizedBox(height: 34),

            // Área de resultados reactiva (Obx)
            Obx(() {
              if (searchController.isLoading.value) {
                return const CircularProgressIndicator();
              }

              //Ahora comprobamos la lista 'searchedActors' en lugar de 'foundedMovies'
              if (searchController.searchedActors.isEmpty) {
                return Column(
                  children: [
                    const SizedBox(height: 120),
                    SvgPicture.asset('assets/no.svg', height: 120, width: 120),
                    const SizedBox(height: 10),
                    const Text(
                      'We Are Sorry, We Can Not Find The Actor :(', // MODIFICADO: Texto adaptado
                      textAlign: TextAlign.center,
                      style:
                          TextStyle(fontSize: 24, fontWeight: FontWeight.w500),
                    ),
                  ],
                );
              }

              // Lista vertical de resultados
              return ListView.separated(
                itemCount: searchController.searchedActors
                    .length, // MODIFICADO: Referencia a lista de actores
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                separatorBuilder: (_, __) => const SizedBox(height: 24),
                itemBuilder: (_, index) {
                  // AÑADIDO: Llamada a objeto Actor (Borrada la referencia a Movie)
                  Actor actor = searchController.searchedActors[index];

                  return GestureDetector(
                    onTap: () => Get.to(DetailsActor(
                        actor:
                            actor)), // MODIFICADO: Navegación a pantalla de detalles de actor
                    child: Row(
                      children: [
                        // Foto de perfil del actor
                        ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Image.network(
                            Api.imageBaseUrl +
                                actor
                                    .profilePath, // MODIFICADO: 'profilePath' en lugar de 'posterPath'
                            height: 180,
                            width: 120,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => Container(
                              height: 180,
                              width: 120,
                              color: Colors.grey,
                              child: const Icon(Icons.person, size: 60),
                            ),
                          ),
                        ),
                        const SizedBox(width: 20),
                        // Información del actor
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                actor
                                    .name, // MODIFICADO: 'actor.name' en lugar de 'movie.title'
                                style: const TextStyle(
                                    fontSize: 20, fontWeight: FontWeight.bold),
                              ),
                              const SizedBox(height: 10),
                              Row(
                                children: [
                                  const Icon(
                                      Icons
                                          .trending_up, // MODIFICADO: Icono 'Popularity'
                                      color: Colors.blueAccent,
                                      size: 18),
                                  const SizedBox(width: 5),
                                  Text(actor.popularity.toStringAsFixed(
                                      1)), // MODIFICADO: Atributo de popularidad
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              );
            }),
          ],
        ),
      ),
    );
  }
}
