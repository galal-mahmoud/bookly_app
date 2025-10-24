import 'package:bookly_app/Features/home/data/models/book_model/book_model.dart';
import 'package:bookly_app/core/utils/functions/custom_url_launcher.dart';
import 'package:bookly_app/core/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class BooksAction extends StatelessWidget {
  const BooksAction({super.key, required this.bookModel});

  final BookModel bookModel;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children:  [
        CustomButton(
          borderRadius:const BorderRadius.only(
            bottomLeft: Radius.circular(12),
            topLeft: Radius.circular(12),
          ),
          backGroundColor: Colors.white,
          textColor: Colors.black,
          text: 'Free', onPressed: () {  },
        ),
        CustomButton(
          borderRadius: const BorderRadius.only(
            bottomRight: Radius.circular(12),
            topRight: Radius.circular(12),
          ),
          backGroundColor: Color(0xffEF8262),
          textColor: Colors.white,
          text: getText(bookModel),
          fontSize: 16, onPressed: () async{
            customUrlLauncher(context, bookModel.volumeInfo!.previewLink);
        },
        ),
      ],
    );
  }

  String getText(BookModel bookModel) {
    if(bookModel.volumeInfo!.previewLink == null){
      return 'Not Available';
    }else{
      return 'Preview';
    }
  }
}
