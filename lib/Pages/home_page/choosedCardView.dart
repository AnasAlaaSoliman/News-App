import 'package:flutter/material.dart';
import 'package:news_app/model/data_model.dart';
import 'package:news_app/services/article_list.dart';
import 'package:news_app/services/news_service.dart';

class Choosedcardview extends StatefulWidget {
  final DataModel category;

  const Choosedcardview({super.key, required this.category});

  @override
  State<Choosedcardview> createState() => _ChoosedcardviewState();
}

class _ChoosedcardviewState extends State<Choosedcardview> {

  List sources = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadSources();
  }

  void loadSources() async {
    sources = await NewsService.getSources(widget.category.id);
    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return Center(child: CircularProgressIndicator());
    }

    return DefaultTabController(
      length: sources.length,
      child: Column(
        children: [
          TabBar(
            isScrollable: true,
            tabs: sources.map((source) {
              return Tab(text: source['name']);
            }).toList(),
          ),

          Expanded(
            child: TabBarView(
              children: sources.map((source) {
                return ArticlesList(sourceId: source['id']);
              }).toList(),
            ),
          )
        ],
      ),
    );
  }
}