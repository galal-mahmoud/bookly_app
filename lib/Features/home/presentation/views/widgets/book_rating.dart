import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../../../core/utils/styles.dart';

class BookRating extends StatelessWidget {
  const BookRating({
    super.key,
    this.mainAxisAlignment = MainAxisAlignment.start, required this.count,
  });
  final int count;

  final MainAxisAlignment mainAxisAlignment;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: mainAxisAlignment,
      children: [
        Icon(FontAwesomeIcons.solidStar, color: const Color(0xffFCE83F), size: 16),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text('4.5', style: Styles.textStyle16),
        ),
        Text('($count)', style: Styles.textStyle14),
      ],
    );
  }
}
