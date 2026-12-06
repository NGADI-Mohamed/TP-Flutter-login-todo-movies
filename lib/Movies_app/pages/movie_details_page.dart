
import 'package:flutter/material.dart';
import '../models/movie.dart';
import '../core/constants.dart';

class MovieDetailsPage extends StatelessWidget {
  // widget parametre 
  final Movie movie;
  // widget constructor
  const MovieDetailsPage({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: ThemeData.dark(),
      child: Scaffold(
        // display the movie title in App Bar
        appBar: AppBar(
          title: Text(movie.title),
        ),
      
        // display the movie info in one scrollable child 
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
      
              // movie image
              Image.network(
                "${Constants.imageUrl}${movie.posterPath}",
                width: double.infinity,
                height: 400,
                fit: BoxFit.cover,  // allow image to cover the available space
              ),
      
              // movie information
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start, // align to left horizontally
                  children: [
      
                    // title
                    Text(
                      movie.title,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
      
                    const SizedBox(height: 10),
      
                    // rating
                    Text("⭐ ${movie.voteAverage} / 10"),
      
                    const SizedBox(height: 10),
      
                    // overview
                    const Text(
                      "Overview",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.amber
                      ),
                    ),
      
                    const SizedBox(height: 5),
      
                    Text(movie.overview),
      
                    const SizedBox(height: 15),
      
                    // release date
                    Text(
                      "Release date : ${movie.releaseDate}",
                      style: TextStyle(fontSize: 16),
                    ),

                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
