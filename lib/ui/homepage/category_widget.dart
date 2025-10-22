import 'package:flutter/material.dart';
import 'package:localeventsapp/styleguide.dart';
import 'package:provider/provider.dart';

import '../../app_state.dart';
import '../../model/category.dart';

class CategoryWidget extends StatefulWidget {
  final Category category;

  const CategoryWidget({Key? key, required this.category}) : super(key: key);

  @override
  CategoryWidgetState createState() => CategoryWidgetState();
}

class CategoryWidgetState extends State<CategoryWidget> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppState>(context);
    final isSelected =
        appState.selectedCategoryId == widget.category.categoryId;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedScale(
        duration: const Duration(milliseconds: 200),
        scale: _isHovered ? 1.1 : 1.0,
        child: GestureDetector(
          onTap: () {
            if (!isSelected) {
              appState.updateCategoryId(widget.category.categoryId);
            }
          },
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 8),
            width: 90,
            height: 90,
            decoration: BoxDecoration(
              border: Border.all(
                  color: isSelected ? Colors.white : Color(0x99FFFFFF),
                  width: 3),
              borderRadius: BorderRadius.all(Radius.circular(16)),
              color: isSelected
                  ? Colors.white
                  : (_isHovered
                      ? Color.fromRGBO(255, 255, 255, 0.3)
                      : Colors.transparent),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Icon(
                  widget.category.icon,
                  color: isSelected
                      ? Theme.of(context).primaryColor
                      : Colors.white,
                  size: 40,
                ),
                SizedBox(
                  height: 10,
                ),
                Text(
                  widget.category.name,
                  style: isSelected
                      ? selectedCategoryTextStyle
                      : categoryTextStyle,
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
