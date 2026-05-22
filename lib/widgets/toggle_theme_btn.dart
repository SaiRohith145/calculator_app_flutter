import 'package:calculator_app_flutter/providers/ThemeProvider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ToggleThemeBtn extends StatelessWidget {
  const ToggleThemeBtn({
    super.key,
  });


  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    return IconButton(onPressed: ()=>themeProvider.toggleTheme(), icon: Icon(themeProvider.isDarkMode ? Icons.wb_sunny_outlined : Icons.wb_sunny));
  }
}