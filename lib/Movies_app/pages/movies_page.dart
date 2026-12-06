import 'package:flutter/material.dart';
import 'package:flutter_colle/Movies_app/core/api_service.dart';
import 'package:flutter_colle/Movies_app/models/movie.dart';
import 'package:flutter_colle/Movies_app/widgets/movie_card.dart';

class MoviesPage extends StatefulWidget {
  const MoviesPage({super.key});

  @override
  State<MoviesPage> createState() => _MoviesPageState();
}

class _MoviesPageState extends State<MoviesPage> {
  // instance of ApiService
  final ApiService apiService = ApiService();
  // create a list of movies (type : Movie)
  List<Movie> movies = [];

  //lifecycle method called only once when the State object is initialized
  @override
  void initState(){
    super.initState();
    fetchMovies();
  }

  Future<void> fetchMovies() async {
    try {
      final data = await apiService.getPopularMovies();
      setState(() {
        movies = data;
      });
    } catch (e) {
      debugPrint("Erreur : $e");
    }
  }
  
  @override
  Widget build(BuildContext context) {
    return Theme(
      data: ThemeData.dark(),
      child: Scaffold(
        // ------------------- App Bar ----------------------
        appBar: AppBar(
          title: Text("Films Populaires  📺"),
          actions: [
            IconButton(
              onPressed: () {
                if(apiService.page > 1){
                  apiService.page --;
                  fetchMovies();
                }
              },
              icon: Icon(Icons.arrow_back_ios),
            ),
            Text("Page ${apiService.page}"),
            IconButton(
              onPressed: () {
                  apiService.page ++;
                  fetchMovies();
              },
              icon: Icon(Icons.arrow_forward_ios),
            ),
          ],
        ),  // 🎥🎬📺
        // ------------------- Body ----------------------
        body: 
          movies.isEmpty
          ? Center(child: CircularProgressIndicator())
          : LayoutBuilder(  // use LayoutBuilder to make responsive grid
              builder: (context, constraints) {
                int columns = 2;
      
                if (constraints.maxWidth >= 1200) {
                  columns = 5;
                } else if (constraints.maxWidth >= 900) {
                  columns = 4;
                } else if (constraints.maxWidth >= 600) {
                  columns = 3;
                }
      
                return GridView.builder(
                  padding: EdgeInsets.all(10), // Adds space around the grid
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: columns,  // display items on 2 columns
                    crossAxisSpacing: 10, // space horizontally between items
                    mainAxisSpacing: 10,  // space vertically between items
                    childAspectRatio: 0.6,  // Width divided by height = 0.7
                  ), 
                  itemCount: movies.length,
                  itemBuilder: (context, index) {  // build item
                    return MovieCard(movie: movies[index]);
                  },
                );
              }
          )
      
      ),
    );
  }
}