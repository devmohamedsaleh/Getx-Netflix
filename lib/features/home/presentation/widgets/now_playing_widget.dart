import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/constants/api_constants.dart';
import '../../logic/home_controller.dart';


class NowPlayingWidget extends StatelessWidget {
  const NowPlayingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final HomeController controller = Get.find<HomeController>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Now Playing",
          style: TextStyle(
            fontSize: 20.92,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
        SizedBox(height: 16),
        Obx(() {
          if (controller.isNowPlayingLoading.value) {
            return Center(child: CircularProgressIndicator());
          }
          if (controller.nowPlayingError.value.isNotEmpty) {
            return Center(
              child: Text(
                controller.nowPlayingError.value,
                style: TextStyle(color: Colors.white),
              ),
            );
          }
          if (controller.nowPlayingMovies.isEmpty) return SizedBox();

          return SizedBox(
            height: 151,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: controller.nowPlayingMovies.length,
              itemBuilder: (context, index) {
                return InkWell(
                  onTap: () {},
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4.0),
                    child: Image.network(
                      "${ApiConstants.imageUrl}${controller.nowPlayingMovies[index].posterPath}",
                    ),
                  ),
                );
              },
            ),
          );
        }),
      ],
    );
  }
}
