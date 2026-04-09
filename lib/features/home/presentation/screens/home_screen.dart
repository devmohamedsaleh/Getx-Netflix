import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../logic/home_controller.dart';
import '../widgets/header_widget.dart';
import '../widgets/now_playing_widget.dart';
import '../widgets/popular_widget.dart';
import '../widgets/top_rated_widget.dart';


class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(HomeController());

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              HeaderWidget(),
              SizedBox(height: 32),
              NowPlayingWidget(),
              SizedBox(height: 16),
              PopularWidget(),
              SizedBox(height: 16),
              //TopRatedWidget(),
            ],
          ),
        ),
      ),
    );
  }
}
