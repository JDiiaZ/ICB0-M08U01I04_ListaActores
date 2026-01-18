import 'dart:convert';
import 'package:movies/api/api.dart';
import 'package:movies/models/movie.dart';
import 'package:http/http.dart' as http;
import 'package:movies/models/review.dart';
import 'package:movies/models/actor_model.dart'; //Añadimos el import para la clase creada "Class Actor"

class ApiService {
  static Future<List<Movie>?> getTopRatedMovies() async {
    List<Movie> movies = [];
    try {
      http.Response response = await http.get(Uri.parse(
          '${Api.baseUrl}movie/top_rated?api_key=${Api.apiKey}&language=en-US&page=1'));
      var res = jsonDecode(response.body);
      res['results'].skip(6).take(5).forEach(
            (m) => movies.add(
              Movie.fromMap(m),
            ),
          );
      return movies;
    } catch (e) {
      return null;
    }
  }

  static Future<List<Movie>?> getCustomMovies(String url) async {
    List<Movie> movies = [];
    try {
      http.Response response =
          await http.get(Uri.parse('${Api.baseUrl}movie/$url'));
      var res = jsonDecode(response.body);
      res['results'].take(6).forEach(
            (m) => movies.add(
              Movie.fromMap(m),
            ),
          );
      return movies;
    } catch (e) {
      return null;
    }
  }

  static Future<List<Movie>?> getSearchedMovies(String query) async {
    List<Movie> movies = [];
    try {
      http.Response response = await http.get(Uri.parse(
          'https://api.themoviedb.org/3/search/movie?api_key=${Api.apiKey}&language=en-US&query=$query&page=1&include_adult=false'));
      var res = jsonDecode(response.body);
      res['results'].forEach(
        (m) => movies.add(
          Movie.fromMap(m),
        ),
      );
      return movies;
    } catch (e) {
      return null;
    }
  }

  static Future<List<Review>?> getMovieReviews(int movieId) async {
    List<Review> reviews = [];
    try {
      http.Response response = await http.get(Uri.parse(
          'https://api.themoviedb.org/3/movie/$movieId/reviews?api_key=${Api.apiKey}&language=en-US&page=1'));
      var res = jsonDecode(response.body);
      res['results'].forEach(
        (r) {
          reviews.add(
            Review(
                author: r['author'],
                comment: r['content'],
                rating: r['author_details']['rating']),
          );
        },
      );
      return reviews;
    } catch (e) {
      return null;
    }
  }

  //Nueva función para añadir los actores populares (Le pasamos la página de la api)
  static Future<List<Actor>?> getPopularActors({int page = 1}) async {
    List<Actor> actors = [];
    try {
      //Llamamos al endpoint de personas populares usando la apiKey2
      http.Response response = await http.get(Uri.parse(
          '${Api.baseUrl}person/popular?api_key=${Api.apiKey2}&language=en-US&page=$page'));

      var res = jsonDecode(response.body);

      //Recorremos los resultados y los convertimos en objetos de tipo Actor
      res['results'].forEach(
        (a) => actors.add(
          Actor.fromMap(a),
        ),
      );
      return actors;
    } catch (e) {
      print("Error cargando actores: $e");
      return null;
    }
  }

  //Nueva funcion para buscar actores por nombre
  static Future<List<Actor>?> searchActors(String query) async {
    List<Actor> actors = [];
    try {
      // Usamos el endpoint 'search/person' pasándole la 'query'
      http.Response response = await http.get(Uri.parse(
          '${Api.baseUrl}search/person?api_key=${Api.apiKey2}&language=en-US&query=$query&page=1'));

      var res = jsonDecode(response.body);
      res['results'].forEach(
        (a) => actors.add(Actor.fromMap(a)),
      );
      return actors;
    } catch (e) {
      print("Error buscando actores: $e");
      return null;
    }
  }

  //Nueva funcion que realiza una petición específica al perfil completo del actor usando su ID único.
  static Future<String> getActorBiography(int actorId) async {
    //Url con el ID del actor
    String url =
        'https://api.themoviedb.org/3/person/$actorId?api_key=${Api.apiKey}&language=en-US';

    try {
      //Llamada a la API de TMDB
      var response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        // Deserializamos el JSON completo del actor
        var data = jsonDecode(response.body);

        // Retornamos el campo 'biography'.
        return data['biography'] != null &&
                data['biography'].toString().isNotEmpty
            ? data['biography']
            : 'No biography available.';
      }
    } catch (e) {
      print("Error en getActorBiography: $e");
    }
    // En caso de fallo, devolvemos un mensaje de error para el usuario
    return 'Error loading biography.';
  }
}
