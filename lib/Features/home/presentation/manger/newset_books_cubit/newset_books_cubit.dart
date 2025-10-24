import 'package:bloc/bloc.dart';
import 'package:bookly_app/Features/home/data/models/book_model/book_model.dart';
import 'package:bookly_app/Features/home/data/repos/home_repo.dart';
import 'package:meta/meta.dart';

part 'newset_books_state.dart';

class NewsetBooksCubit extends Cubit<NewsetBooksState> {
  NewsetBooksCubit(this.homeRepo) : super(NewsetBooksInitial());

  final HomeRepo homeRepo;

  Future<void> fetchNewsetBooks() async {
    var result = await homeRepo.fetchNewsetBooks();
    result.fold(
      (failure) {
        emit(NewsetBooksFailure(errMessage: failure.errorMessage));
      },
      (books) {
        emit(NewsetBooksSuccess(books: books));
      },
    );
  }
}
