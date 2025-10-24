import 'package:bookly_app/Features/home/presentation/manger/newset_books_cubit/newset_books_cubit.dart';
import 'package:bookly_app/core/widgets/custom_failure_widget.dart';
import 'package:bookly_app/core/widgets/custom_skeletonizer_best_seller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../home/presentation/views/widgets/best_seller_list_view_item.dart';

class SearchResultListView extends StatelessWidget {
  const SearchResultListView({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: BlocBuilder<NewsetBooksCubit, NewsetBooksState>(
        builder: (context, state) {
          if(state is NewsetBooksSuccess){
            return ListView.builder(
              clipBehavior: Clip.none,
              physics: NeverScrollableScrollPhysics(),
              padding: EdgeInsets.zero,
              itemCount: 10,
              itemBuilder: (context, index) => BestSellerListViewItem(
                bookModel: state.books[index],

            ));
          }else if(state is NewsetBooksFailure){
            return CustomFailureWidget(text: state.errMessage);
          }else {
            return CustomSkeletonizerBestSeller();
          }
        },
      ),
    );
  }
}


