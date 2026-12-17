import 'package:flutter/material.dart';

import 'pages/portfolio_dashboard_page.dart';
import 'theme/dashboard_theme.dart';

void main() {
  runApp(const PortfolioApp());
}

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Muhamad Fikri — Portfolio',
      debugShowCheckedModeBanner: false,
      theme: buildDashboardTheme(),
      home: const PortfolioDashboardPage(),
    );
  }
}
