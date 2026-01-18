import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:movies/api/api.dart';
import 'package:movies/api/api_service.dart';
import 'package:movies/controllers/bottom_navigator_controller.dart';
import 'package:movies/controllers/movies_controller.dart';
import 'package:movies/controllers/search_controller.dart';
import 'package:movies/widgets/search_box.dart';

//Imports que no se utilizan
//import 'package:movies/widgets/tab_builder.dart';
//import 'package:movies/widgets/top_rated_item.dart';

//Imports nuevos
import 'package:movies/models/actor_model.dart';
import 'package:movies/widgets/actor_item.dart';
import 'package:movies/screens/details_actor.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final MoviesController controller = Get.put(MoviesController());
  final SearchController1 searchController = Get.put(SearchController1());

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 24,
          vertical: 42,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                //Texto búsqueda de actores
                'Que actor quieres buscar?',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 24,
                ),
              ),
            ),
            const SizedBox(height: 24),
            SearchBox(
              onSumbit: () {
                String search =
                    Get.find<SearchController1>().searchController.text;
                Get.find<SearchController1>().searchController.text = '';
                Get.find<SearchController1>().search(search);
                //Redirección automática (Pantalla de búsqueda) tras buscar
                Get.find<BottomNavigatorController>().setIndex(1);
                FocusManager.instance.primaryFocus?.unfocus();
              },
            ),
            const SizedBox(height: 34),

            //Bloque Obx original que mostraba el Top Rated de películas
            // Obx( ... lista horizontal de películas ... )

            //Nuevo bloque para mostrar Actores Populares (TMDB Actors)
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'TMDB Actors',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 24,
                ),
              ),
            ),
            const SizedBox(height: 24),

            //FutureBuilder para consumir la lista de actores de la API (Página 1)
            FutureBuilder<List<Actor>?>(
              future: ApiService.getPopularActors(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (!snapshot.hasData || snapshot.data == null) {
                  return const Center(
                      child: Text('No se pudieron cargar los actores'));
                }
                return SizedBox(
                  height: 300,
                  child: ListView.separated(
                    itemCount: snapshot.data!.length,
                    scrollDirection: Axis.horizontal,
                    separatorBuilder: (_, __) => const SizedBox(width: 24),
                    itemBuilder: (_, index) {
                      //Usamos el nuevo widget ActorItem para la lista principal
                      return ActorItem(
                        actor: snapshot.data![index],
                        index: index + 1,
                      );
                    },
                  ),
                );
              },
            ),
            const SizedBox(height: 30),

            //Segunda sección de actores (Variedad)
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Other Popular People',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 20),

            //Segunda lista de actores (Página 2 de la API)
            SizedBox(
              height: 150,
              child: FutureBuilder<List<Actor>?>(
                future: ApiService.getPopularActors(
                    page: 2), //Llamamos a la página 2 para no repetir datos
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (!snapshot.hasData || snapshot.data == null) {
                    return const Text('No data found');
                  }

                  return ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: snapshot.data!.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 15),
                    itemBuilder: (context, index) {
                      Actor actor = snapshot.data![index];
                      return GestureDetector(
                        //Navegación directa al detalle del actor al pulsar la foto
                        onTap: () => Get.to(DetailsActor(actor: actor)),
                        child: Column(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: Image.network(
                                Api.imageBaseUrl + actor.profilePath,
                                height: 100,
                                width: 80,
                                fit: BoxFit.cover,
                                errorBuilder: (_, __, ___) => Container(
                                  height: 100,
                                  width: 80,
                                  color: Colors.grey,
                                  child: const Icon(Icons.person),
                                ),
                              ),
                            ),
                            const SizedBox(height: 5),
                            SizedBox(
                              width: 80,
                              child: Text(
                                actor.name,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                    fontSize: 12, color: Colors.white),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  );
                },
              ),
            ),

            //Comentamos toda la sección de Tabs (Now Playing, Upcoming...)
            // DefaultTabController( ... )
          ],
        ),
      ),
    );
  }
}
