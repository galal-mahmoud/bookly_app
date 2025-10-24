import 'package:bookly_app/Features/home/data/models/book_model/book_model.dart';
import 'package:flutter/material.dart';

import '../../../../../core/utils/styles.dart';
import 'book_rating.dart';
import 'books_action.dart';
import 'featured_book_image.dart';

class BookDetailsSection extends StatelessWidget {
  const BookDetailsSection({super.key, required this.bookModel});

  final BookModel bookModel;
  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30.0),
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: width * 0.2,
                  vertical: 20,
                ),
                child: FeaturedBookImage(
                  aspectRatio: 0.8 / 1.2,
                  radius: 24,
                  image: bookModel.volumeInfo!.imageLinks!.thumbnail!,
                ),
              ),
               Padding(
                padding: const EdgeInsets.only(top: 12.0, bottom: 4),
                child: Text(bookModel.volumeInfo!.title!, style: Styles.textStyle30, textAlign: TextAlign.center,),
              ),
              Text(
                bookModel.volumeInfo!.authors![0],
                style: Styles.textStyle18.copyWith(
                  fontStyle: FontStyle.italic,
                  color: Colors.grey.withValues(alpha: 0.8),
                ),
              ),
              BookRating(mainAxisAlignment: MainAxisAlignment.center, count: bookModel.volumeInfo!.pageCount!,),
              const SizedBox(height: 32),
              BooksAction(bookModel: bookModel,),
            ],
          ),
        ),
      ],
    );
  }
}
