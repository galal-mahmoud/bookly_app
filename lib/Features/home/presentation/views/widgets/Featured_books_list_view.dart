import 'package:bookly_app/core/utils/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../../core/widgets/custom_failure_widget.dart';
import '../../manger/featured_books_cubit/featured_books_cubit.dart';
import 'featured_book_image.dart';

class FeaturedBooksListView extends StatelessWidget {
  const FeaturedBooksListView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FeaturedBooksCubit, FeaturedBooksState>(
      builder: (context, state) {
        if (state is FeaturedBooksSuccess) {
          return SizedBox(
            height: MediaQuery.of(context).size.height * .25,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: 6,
              itemBuilder: (context, index) => GestureDetector(
                onTap: (){
                  GoRouter.of(context).push(AppRouter.kBookDetailsView, extra: state.books[index]);
                },
                child: FeaturedBookImage(
                  aspectRatio: 1.3 / 2,
                  radius: 12,
                  image: state.books[index].volumeInfo!.imageLinks?.thumbnail ?? '',
                ),
              ),
            ),
          );
        } else if (state is FeaturedBooksFailure) {
          return CustomFailureWidget(text: state.errorMessage);
        } else {
          return Skeletonizer(
            enabled: true,
            child: SizedBox(
              height: MediaQuery.of(context).size.height * .25,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 6,
                itemBuilder: (context, index) => const FeaturedBookImage(
                  aspectRatio: 1.3 / 2,
                  radius: 12,
                  image:
                      'https://images.unsplash.com/photo-1503023345310-bd7c1de61c7d',
                ),
              ),
            ),
          );
        }
      },
    );
  }
}
