import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:news_app/Pages/home_page/choosedCardView.dart';
import 'package:news_app/Pages/home_page/home_Cards.dart';
import 'package:news_app/model/data_model.dart';

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  DataModel? selectedCard;

  List<DataModel> modelList = [
    DataModel(
      id: 'general',
      title: "General",
      image: "assets/images/light/general_dark.png",
    ),
    DataModel(
      id: "business",
      title: "Business",
      image: "assets/images/light/busniess_dark11.png",
    ),
    DataModel(
      id: "sport",
      title: "Sport",
      image: "assets/images/light/sport_dark.png",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 80,
        title: Text(selectedCard?.title ?? "Home"),
        centerTitle: true,
        actionsPadding: EdgeInsets.symmetric(horizontal: 16),
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.search, size: 30)),
        ],
      ),

      drawer: Drawer(
        backgroundColor: Colors.black,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              alignment: Alignment.center,
              color: Colors.white,
              height: 190,
              child: Text(
                "News App",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.w500),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Container(
                child: Column(spacing: 24,
                  children: [
                    Bounceable(
                      onTap: onDrawerTap,
                      child: Row(
                        spacing: 8,
                        children: [
                          Icon(Icons.home_outlined, size: 40, color: Colors.white),
                          Text(
                            "Go To Home",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Divider(color: Colors.white,thickness: 2,),
                    Row(
                      spacing: 8,
                      children: [
                        Icon(Icons.imagesearch_roller_outlined, size: 40, color: Colors.white),
                        Text(
                          "Theme",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    Divider(color: Colors.white,thickness: 2,),
                    Row(
                      spacing: 8,
                      children: [
                        Icon(Icons.language_outlined, size: 40, color: Colors.white),
                        Text(
                          "Language",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      body: selectedCard == null
          ? SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 15),
              child: Column(
                children: [
                  Text(
                    "Good Morning \nHere is Some News For You",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.w500),
                  ),
                  ...List.generate(modelList.length, (index) {
                    return HomeCards(
                      ontap: onCardTap,
                      isleft: index % 2 == 0,
                      dataModel: modelList[index],
                    );
                  }),
                ],
              ),
            )
          : Choosedcardview(category: selectedCard!),
    );
  }

  void onDrawerTap() {
    setState(() {
      selectedCard = null;
      Navigator.pop(context);
    });
  }

  void onCardTap(DataModel dataModel) {
    setState(() {
      selectedCard = dataModel;
    });
  }
}
