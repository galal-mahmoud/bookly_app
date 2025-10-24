import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../Features/home/presentation/views/widgets/book_rating.dart';
import '../../Features/home/presentation/views/widgets/newset_image.dart';
import '../utils/styles.dart';

class CustomSkeletonizerBestSeller extends StatelessWidget {
  const CustomSkeletonizerBestSeller({ super.key, });

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      enabled: true,
        child: ListView.builder(
          itemCount: 6,
          itemBuilder: (context, index) {
           return Row(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: SizedBox(
                    height: 125,
                    child: NewsetImage(aspectRatio: 1.55 / 2.5, image: 'https://images.unsplash.com/photo-1503023345310-bd7c1de61c7d'),
                  ),
                ),
                SizedBox(width: 20),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: MediaQuery.of(context).size.width * 0.5,
                        child: Text(
                          'bookModel volumeInfo',
                          style: Styles.textStyle20.copyWith(
                            fontFamily: 'GTSectraFineRegular',
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      SizedBox(height: 3),
                      Text(
                        'bookModel.volumeInfo',
                        style: Styles.textStyle14.copyWith(color: Colors.grey),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '19.99 \$',
                            style: Styles.textStyle20.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          BookRating(count: 25,),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ));
  }
}
