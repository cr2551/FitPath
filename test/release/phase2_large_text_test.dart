import 'package:fitpath/core/theme/app_theme.dart';
import 'package:fitpath/core/utils/units.dart';
import 'package:fitpath/features/nutrition/presentation/recipe_ideas/recipe_ideas_view.dart';
import 'package:fitpath/features/nutrition/presentation/recipe_ideas/recipe_ideas_view_data.dart';
import 'package:fitpath/features/planning/presentation/what_if_view.dart';
import 'package:fitpath/features/planning/presentation/projection_chart.dart';
import 'package:fitpath/features/progress/presentation/weight/weight_chart.dart';
import 'package:fitpath/features/reports/presentation/weekly_report_view.dart';
import 'package:fitpath/shared/models/enums.dart';
import 'package:fitpath/shared/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('weekly report fits a small phone at 200% text', (tester) async {
    tester.view.physicalSize = const Size(360 * 3, 780 * 3);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context)
              .copyWith(textScaler: const TextScaler.linear(2)),
          child: child!,
        ),
        home: WeeklyReportView(
          weekLabel: '28 Dec 2025 – 3 Jan 2026',
          data: const WeeklyReportViewData(
            weekLabel: '28 Dec 2025 – 3 Jan 2026',
            canGoNext: true,
            isEmpty: false,
            nutrition: [
              ReportFigure(
                label: 'Average intake',
                value: '2,100',
                unit: 'kcal',
                previous: 'Last week 1,800 kcal (+300)',
              ),
              ReportFigure(
                label: 'Protein vs target',
                value: '90%',
                previous: 'Last week 90% (0 pts)',
              ),
            ],
            training: [
              ReportFigure(
                label: 'Volume',
                value: '325',
                unit: 'kg',
                previous: 'Last week 300 kg (+25)',
              ),
            ],
            weight: [
              ReportFigure(
                label: 'Last weigh-in',
                value: '79.4',
                unit: 'kg',
                previous: 'Last week 80 kg (−0.6)',
              ),
            ],
          ),
          callbacks: WeeklyReportCallbacks(
            onPrevious: () {},
            onNext: () {},
            onExercise: (_) {},
            onRetry: () {},
          ),
        ),
      ),
    );
    expect(tester.takeException(), isNull);
    await tester.drag(find.byType(ListView), const Offset(0, -700));
    await tester.pump();
    expect(tester.takeException(), isNull);
  });

  testWidgets('recipe ideas fit a small phone at 200% text', (tester) async {
    tester.view.physicalSize = const Size(360 * 3, 780 * 3);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context)
              .copyWith(textScaler: const TextScaler.linear(2)),
          child: child!,
        ),
        home: RecipeIdeasView(
          target: 'Adding to Dinner · Today',
          body: const IdeasLoaded(
            headline: '640 kcal left',
            over: false,
            rows: [
              RecipeIdeaRow(
                foodId: 1,
                name: 'Overnight yogurt pots with honey and toasted granola',
                kcal: '640',
                macros: 'P 32 g · C 41 g · F 12 g',
                reasons: ['Uses 100% of the 640 kcal left'],
              ),
            ],
            categories: [DropdownOption(null, 'All categories')],
            diets: [DropdownOption(null, 'All diets')],
            category: null,
            diet: null,
            hasRecipes: true,
          ),
          onOpen: (_) {},
          onCategory: (_) {},
          onDiet: (_) {},
          onSetTargets: () {},
          onCreateRecipe: () {},
          onRetry: () {},
        ),
      ),
    );
    expect(tester.takeException(), isNull);
    await tester.drag(find.byType(ListView), const Offset(0, -700));
    await tester.pump();
    expect(tester.takeException(), isNull);
  });

  testWidgets('what-if projection fits a small phone at 200% text', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    tester.view.physicalSize = const Size(360 * 3, 780 * 3);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context)
              .copyWith(textScaler: const TextScaler.linear(2)),
          child: child!,
        ),
        home: WhatIfView(
          data: WhatIfViewData(
            initialKcal: 2000,
            activity: ActivityLevel.moderate,
            activityOptions: const [
              DropdownOption(ActivityLevel.moderate, 'Moderate'),
            ],
            initialTarget: 85,
            weightUnit: 'kg',
            targetRange: const ValueRange(30, 350),
            result: WhatIfResult(
              measured: [ChartPoint(DateTime(2026, 11, 1), 91)],
              projected: [
                ChartPoint(DateTime(2026, 11, 18), 90),
                ChartPoint(DateTime(2027, 3, 12), 85),
              ],
              target: 85,
              estimatedDate: '12 Mar 2027',
              weeklyPace: '−0.5 kg a week',
              warnings: const ['This projection is based on estimates.'],
              disclaimer: 'Actual results will vary.',
              explanation: 'Estimate',
              notes: const [],
            ),
          ),
          callbacks: WhatIfCallbacks(
            onKcal: (_) {},
            onActivity: (_) {},
            onTarget: (_) {},
            onApply: () {},
            onEditDetails: () {},
            onRetry: () {},
          ),
        ),
      ),
    );
    expect(tester.takeException(), isNull);
    await tester.drag(find.byType(ListView), const Offset(0, -700));
    await tester.pump();
    expect(tester.takeException(), isNull);
    await tester.ensureVisible(find.byType(ProjectionChart));
    await tester.pump();
    expect(
      find.bySemanticsLabel(
        RegExp(
          'Projected weight from 90 kg on 18 Nov 2026 '
          'to 85 kg on 12 Mar 2027',
        ),
      ),
      findsOneWidget,
    );
    await tester.drag(find.byType(ListView), const Offset(0, -700));
    await tester.pump();
    expect(tester.takeException(), isNull);
    semantics.dispose();
  });
}
