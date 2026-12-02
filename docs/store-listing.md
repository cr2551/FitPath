# Google Play store listing

Draft copy and an asset checklist. Capture screenshots near the end, from a
release build with realistic sample data (never real personal data).

## App details

| Field | Value |
|---|---|
| App name (30 chars max) | FitPath: Food & Workout Log |
| Category | Health & Fitness |
| Contact email | (the developer account email) |
| Privacy policy | https://cr2551.github.io/FitPath/privacy-policy |
| Contains ads | No |
| In-app purchases | No |

## Short description (80 chars max)

> Track food, recipes, workouts and weight. No account; data stays on your phone.

(79 characters.)

## Full description (4,000 chars max)

> FitPath is a simple fitness tracker that keeps everything on your phone.
> No account, no cloud, no ads.
>
> **Food and macros**
> - Log meals from a built-in list of common foods, or search millions of
>   packaged products in Open Food Facts.
> - See calories against your goal, split into protein, carbs and fat.
> - Create your own foods with the values from the label.
> - Build recipes from ingredients, log a serving and see recipe ideas ranked
>   against the calories and macros left in your day.
> - Explore bundled recipes and ingredient substitutions, with nutrition
>   shown as an estimate.
>
> **Workouts**
> - Log exercises, sets, reps and weight as you train.
> - Pick from about 80 common exercises or add your own.
> - Compare your best sets with last time.
> - Review personal records, workout streaks and estimated strength trends.
>
> **Weight and progress**
> - Log your weight and follow the trend toward your target.
> - Charts for weight, calories and workouts over 7 days to all time.
> - Compare your food, workouts and weight with the previous week.
> - Try a what-if calculator to see an estimated weight trend for a daily
>   calorie intake; actual results may differ.
>
> **Your dashboard**
> - Choose the cards you want on Home and put them in your order.
> - Start with a layout that suits your goal: lose weight, build muscle,
>   maintain, get stronger or general fitness.
>
> **Private by design**
> - Everything is stored only on your device.
> - Export a backup file whenever you like, and restore it on a new phone.
>
> FitPath gives estimates and tracking tools, not medical advice. Talk to a
> doctor or dietitian before major changes to your diet or training.
>
> Food data from Open Food Facts (openfoodfacts.org), available under the
> Open Database License. Bundled recipe data is adapted from UniTools
> (theunitools.com), and substitution data from Wikibooks Cookbook
> contributors; both adaptations are CC BY-SA 4.0.

## Graphics checklist

| Asset | Spec | Status |
|---|---|---|
| App icon | 512 × 512 PNG, 32-bit, no transparency. Export from `assets/icon/icon.png`. | To export |
| Feature graphic | 1024 × 500 PNG/JPG. Açaí background, white chart glyph on the left, "FitPath" in Barlow Condensed Bold white, tagline "Food, workouts, weight. On your phone." No device frames or screenshots in it. | To make |
| Phone screenshots | 2–8, 9:16, at least 1080 px on the short side | To capture |

### Screenshots to capture (in this order)

1. **Home**: calories ring on track, quick actions, weight card.
2. **Nutrition day**: a full day with all four meals.
3. **Recipe ideas**: ranked suggestions and remaining calories.
4. **Recipe builder**: ingredients, servings and estimated nutrition.
5. **Active workout**: an exercise with completed sets.
6. **Exercise history**: personal records and estimated strength chart.
7. **Progress, Weight**: 90-day chart trending toward the target.
8. **Weekly report**: food, training and weight compared with the prior week.

Captions (optional overlay, Barlow Condensed, ink on white):
"Calories and macros at a glance", "Log a meal in seconds",
"Recipes that fit your day", "Every set, every rep", "See the trend",
"Your week in one view", "No account. Your data stays on your phone."

## Before submitting

- [ ] Signed bundle built (`docs/release.md`) and tested on a phone.
- [ ] Privacy policy published (GitHub Pages enabled).
- [ ] Data safety form filled from `docs/play-data-safety.md`.
- [ ] Content rating questionnaire done.
- [ ] Target API level meets the current Play requirement.
