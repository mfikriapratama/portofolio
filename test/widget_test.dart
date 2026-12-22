import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:portofikri/data/portfolio_data.dart';
import 'package:portofikri/data/shared_string.dart';
import 'package:portofikri/main.dart';
import 'package:portofikri/theme/dashboard_theme.dart';
import 'package:portofikri/widgets/quick_stats_grid.dart';

void main() {
  Future<void> pumpPortfolioAtSize(WidgetTester tester, Size size) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const PortfolioApp());
    await tester.pumpAndSettle();
  }

  testWidgets('Menampilkan dashboard portofolio lengkap di desktop', (
    WidgetTester tester,
  ) async {
    await pumpPortfolioAtSize(tester, const Size(1440, 1200));

    expect(find.text('Portfolio Dashboard'), findsOneWidget);
    expect(find.byType(Image), findsOneWidget);
    expect(find.text(PortfolioData.profile.initials), findsNothing);
    expect(find.text(PortfolioData.profile.name), findsOneWidget);
    expect(find.text(PortfolioData.profile.role), findsOneWidget);

    expect(find.text('GitHub'), findsOneWidget);
    expect(find.text('LinkedIn'), findsOneWidget);
    expect(find.text('Email'), findsOneWidget);

    for (final stat in PortfolioData.quickStats) {
      expect(find.text(stat.label), findsOneWidget);
      expect(find.text(stat.value), findsOneWidget);
    }

    for (final group in PortfolioData.skillGroups) {
      expect(find.text(group.title), findsOneWidget);
    }

    expect(find.text('MyHartono'), findsOneWidget);
    expect(find.text('iBranch – Infrastructure Branch'), findsOneWidget);
    expect(find.text('JITU – Jendela Informasi Terpadu UMKM'), findsOneWidget);
    expect(find.text('eAbsensi'), findsOneWidget);
    expect(
      find.text('Action — Activity Monitoring Application'),
      findsOneWidget,
    );
    expect(find.text('IKI — PPOB & Digital Transaction'), findsOneWidget);
    expect(find.text('Waroong – Mobile Application'), findsOneWidget);
    expect(find.text('Client: the-alamui.com'), findsOneWidget);
    expect(find.text('Bale Syariah'), findsOneWidget);
    expect(find.text('ShumiPlay'), findsOneWidget);
    expect(find.text('Production'), findsNWidgets(4));
    expect(find.text('Production · Internal'), findsOneWidget);
    expect(find.text('Production · Discontinued'), findsOneWidget);
    expect(find.text('Prototype / UAT'), findsOneWidget);
    expect(find.text('Prototype'), findsNWidgets(2));

    expect(find.text(PortfolioData.labels.experienceTitle), findsNWidgets(2));
    expect(tester.takeException(), isNull);
  });

  testWidgets('Dashboard responsif di layar mobile tanpa error overflow', (
    WidgetTester tester,
  ) async {
    await pumpPortfolioAtSize(tester, const Size(390, 844));

    expect(find.text(PortfolioData.profile.name), findsOneWidget);
    expect(find.text('MyHartono'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text(PortfolioData.labels.footerNote),
      300,
    );
    expect(find.text(PortfolioData.labels.footerNote), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Section muncul dengan animasi saat masuk viewport', (
    WidgetTester tester,
  ) async {
    await pumpPortfolioAtSize(tester, const Size(390, 844));

    final experienceHeader = find
        .text(PortfolioData.labels.experienceTitle)
        .last;
    final revealAnimation = find
        .ancestor(of: experienceHeader, matching: find.byType(AnimatedOpacity))
        .first;

    expect(tester.widget<AnimatedOpacity>(revealAnimation).opacity, 0);

    await tester.scrollUntilVisible(experienceHeader, 250);
    await tester.pumpAndSettle();

    expect(tester.widget<AnimatedOpacity>(revealAnimation).opacity, 1);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Dashboard aman di layar sangat sempit (320px) dan tablet', (
    WidgetTester tester,
  ) async {
    await pumpPortfolioAtSize(tester, const Size(320, 640));
    await tester.scrollUntilVisible(
      find.text(PortfolioData.labels.footerNote),
      250,
    );
    expect(find.text(PortfolioData.labels.footerNote), findsOneWidget);
    expect(tester.takeException(), isNull);

    await pumpPortfolioAtSize(tester, const Size(768, 1024));
    expect(find.text('MyHartono'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'Tombol kontak menyalin nilai ke clipboard dan menampilkan SnackBar',
    (WidgetTester tester) async {
      String? copiedText;
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        (MethodCall methodCall) async {
          if (methodCall.method == 'Clipboard.setData') {
            final args = methodCall.arguments as Map<dynamic, dynamic>;
            copiedText = args['text'] as String?;
          }
          return null;
        },
      );
      addTearDown(() {
        tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
          SystemChannels.platform,
          null,
        );
      });

      await pumpPortfolioAtSize(tester, const Size(1280, 900));

      await tester.tap(find.text('Email'));
      await tester.pumpAndSettle();

      final emailContact = PortfolioData.profile.contacts.firstWhere(
        (c) => c.kind == ContactKind.email,
      );
      expect(copiedText, emailContact.value);
      expect(find.byType(SnackBar), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('Kartu statistik menyala saat pointer di-hover', (
    WidgetTester tester,
  ) async {
    final stat = PortfolioData.quickStats.first;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(body: QuickStatsGrid(stats: [stat])),
      ),
    );

    final gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
    await gesture.addPointer(location: Offset.zero);
    await gesture.moveTo(tester.getCenter(find.text(stat.label)));
    await tester.pumpAndSettle();

    final card = tester.widget<AnimatedContainer>(
      find.byType(AnimatedContainer),
    );
    final decoration = card.decoration! as BoxDecoration;
    expect(decoration.color, DashboardColors.surfaceElevated);
    expect(
      decoration.border!.top.color,
      DashboardColors.primary.withValues(alpha: 0.65),
    );
  });

  testWidgets('Tautan AppStore eAbsensi memakai URL App Store yang benar', (
    WidgetTester tester,
  ) async {
    String? copiedText;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (MethodCall methodCall) async {
        if (methodCall.method == 'Clipboard.setData') {
          final args = methodCall.arguments as Map<dynamic, dynamic>;
          copiedText = args['text'] as String?;
        }
        return null;
      },
    );
    addTearDown(() {
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        null,
      );
    });

    await pumpPortfolioAtSize(tester, const Size(1280, 900));

    final appStoreLink = find.text(SharedString.appStore);
    await tester.scrollUntilVisible(appStoreLink, 250);
    await tester.tap(appStoreLink);
    await tester.pumpAndSettle();

    expect(
      copiedText,
      'https://apps.apple.com/id/app/eabsensi-v2/id6747309418',
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('Tombol navigasi cepat menggulir ke section Experience', (
    WidgetTester tester,
  ) async {
    await pumpPortfolioAtSize(tester, const Size(1280, 720));

    final projectsTab = find.text('Projects');
    final gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
    await gesture.addPointer(location: Offset.zero);
    addTearDown(gesture.removePointer);
    await gesture.moveTo(tester.getCenter(projectsTab));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Experience').first);
    await tester.pumpAndSettle();

    final experienceFinder = find
        .text(PortfolioData.labels.experienceTitle)
        .last;
    expect(experienceFinder, findsOneWidget);
    expect(tester.getTopLeft(experienceFinder).dy, lessThan(720));
    expect(tester.takeException(), isNull);
  });
}
