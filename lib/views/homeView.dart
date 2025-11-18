import 'package:flutter/material.dart';
import 'package:newsapp/widgets/catogry_listview.dart';
import 'package:newsapp/widgets/news_listview.dart';

class Homeview extends StatelessWidget {
  const Homeview({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          centerTitle: true,
          elevation: 0,
          title: const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'News',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w500,
                  fontFamily: AutofillHints.transactionAmount,
                ),
              ),
              Text(
                'Cloud ',
                style: TextStyle(
                  color: Colors.orange,
                  fontSize: 24,
                  fontWeight: FontWeight.w500,
                  fontFamily: AutofillHints.transactionAmount,
                ),
              ),
            ],
          ),
        ),
        body: const Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 16,
            ),
            child: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: CategoriesListView(),
                ),
                SliverToBoxAdapter(
                  child: SizedBox(
                    height: 14,
                  ),
                ),
                NewsListView(),
              ],
            )
            // Column(
            //   children: [
            //     CategoriesListView(),
            //     SizedBox(
            //       height: 14,
            //     ),
            //     Expanded(
            //       child: NewsListView(),
            //     ),
            //   ],
            // ),
            ));
  }
}
