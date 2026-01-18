import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:movies/api/api_service.dart';
// import 'package:movies/models/movie.dart';
import 'package:movies/models/actor_model.dart';

class SearchController1 extends GetxController {
  TextEditingController searchController = TextEditingController();
  //Cambiamos la lista
  var searchedActors = <Actor>[].obs;
  var isLoading = false.obs;

  void search(String query) async {
    isLoading.value = true;

    //Llamamos a la nueva función
    var results = await ApiService.searchActors(query);

    if (results != null) {
      searchedActors.assignAll(results);
    }
    isLoading.value = false;
  }
}
// class SearchController1 extends GetxController {
//   TextEditingController searchController = TextEditingController();
//   var searchText = ''.obs;
//   var foundedMovies = <Movie>[].obs;
//   var isLoading = false.obs;
//   void setSearchText(text) => searchText.value = text;
//   void search(String query) async {
//     isLoading.value = true;
//     foundedMovies.value = (await ApiService.getSearchedMovies(query)) ?? [];
//     isLoading.value = false;
//   }
// }
