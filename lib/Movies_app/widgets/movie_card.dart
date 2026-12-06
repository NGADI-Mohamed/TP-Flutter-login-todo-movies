import 'package:flutter/material.dart';
import 'package:flutter_colle/Movies_app/core/constants.dart';
import 'package:flutter_colle/Movies_app/models/movie.dart';
import 'package:flutter_colle/Movies_app/pages/movie_details_page.dart';

class MovieCard extends StatelessWidget {
  // parametre
  final Movie movie;
  // constructor
  const MovieCard({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return InkWell(  // to make the card clickable
      hoverColor: Colors.transparent,
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => MovieDetailsPage(movie: movie),
          ),
        );
      },
      child: Card(  // card widget
        // make content follow card shape
        clipBehavior: Clip.antiAlias,
        // shadow
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // movie image
            Expanded(
              child: Image.network(
                "${Constants.imageUrl}${movie.posterPath}",
                fit: BoxFit.cover, width: double.infinity,
              ),
            ),
            // movie title
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                movie.title,
                maxLines: 1, overflow: TextOverflow.ellipsis,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ),
            // movie rating
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                "⭐ ${movie.voteAverage.toStringAsFixed(1)} / 10",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}