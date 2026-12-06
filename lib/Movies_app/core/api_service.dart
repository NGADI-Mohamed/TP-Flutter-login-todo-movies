import 'dart:convert';
import 'package:flutter_colle/Movies_app/core/constants.dart';
import 'package:flutter_colle/Movies_app/models/movie.dart';
import 'package:http/http.dart' as http;

class ApiService {
  int page = 1;

  // method that return list of Movie objects
  Future<List<Movie>> getPopularMovies() async {
    // send http request to api and store it in response
    final response = await http.get(Uri.parse("${Constants.baseUrl}/movie/popular?api_key=${Constants.apiKey}&page=$page"));  // you can use /trending/movie/week

    // verify statu code : 200 Request successful
    if(response.statusCode == 200){
      // store the results json in data
      final List<dynamic> data = json.decode(response.body)['results'];
      // convert json into list of Movie objects
      return data.map((json) => Movie.fromJson(json)).toList();
    } else {
      throw Exception("Erreur de chargement des films");
    }
  }

}