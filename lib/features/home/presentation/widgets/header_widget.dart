import 'package:flutter/material.dart';

class HeaderWidget extends StatelessWidget {
  const HeaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Text(
              "For Saurabh Saini",
              style: TextStyle(
                fontSize: 22,
                color: Colors.white,
                fontWeight: FontWeight.w500,
              ),
            ),
            Spacer(),
            Image.asset("assets/icons/cast_icon.png"),
            SizedBox(width: 4),
            Image.asset("assets/icons/download_icon.png"),
            SizedBox(width: 4),
            Image.asset("assets/icons/search_icon.png"),
          ],
        ),
        SizedBox(height: 14),
        Row(
          spacing: 6,
          children: [
            _FilterChip(label: "TV Show"),
            _FilterChip(label: "Movies"),
            _FilterChip(label: "Categories"),
          ],
        ),
      ],
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  const _FilterChip({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 93,
      height: 33,
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.grey),
      ),
      child: Center(
        child: Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
