import 'package:bookly_app/Features/home/presentation/manger/similar_books_cubit/similar_books_cubit.dart';
import 'package:bookly_app/Features/home/presentation/views/widgets/featured_book_image.dart';
import 'package:bookly_app/core/widgets/custom_failure_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../data/models/book_model/book_model.dart';

class SimilarBooksListView extends StatelessWidget {
  const SimilarBooksListView({
    super.key,
    required this.height,
  });

  final double height;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SimilarBooksCubit, SimilarBooksState>(
      builder: (context, state) {
        if (state is SimilarBooksSuccess) {
          return SizedBox(
            height: height,
            child: ListView.builder(
              itemCount: 6,
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                return FeaturedBookImage(aspectRatio: 1.2 / 2, image: state.books[index].volumeInfo!.imageLinks?.thumbnail ?? '');
              },
            ),
          );
        } else if (state is SimilarBooksFailure) {
          return CustomFailureWidget(text: state.errMessage);
        } else {
          return Skeletonizer(
            enabled: true,
            child: SizedBox(
              height: height,
              child: ListView.builder(
                itemCount: 6,
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  return FeaturedBookImage(aspectRatio: 1.2 / 2, image:  '');
                },
              ),
            ),
          );
        }
      },
    );
  }
}
