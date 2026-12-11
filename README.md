# BMI Calculator (Flutter)

A small Flutter app that calculates body mass index. You enter your name, pick your date of birth, choose male or female, set your height and weight with plus and minus buttons, and the app opens a result page with your BMI, the category it falls into and a short line on what that category means. No third-party packages: the app is Flutter and Dart only, the math is local, and it works offline.

## Screenshots

<!-- Replace this line with real screenshots and delete the paragraph below it. Example:
<p>
  <img src="screenshots/welcome.png" width="240" alt="Welcome">
  <img src="screenshots/form.png" width="240" alt="Form">
  <img src="screenshots/result.png" width="240" alt="Result">
</p>
-->

Screenshots go here: the welcome page, the form, and the result page.

## Features

- Welcome page, then a form, then a result page: three screens, one job each.
- Name field and a date picker for the date of birth. The age shown on the result is calculated from that date, with the birthday counted correctly if it has not come round yet this year.
- Male and female selection as two tappable cards.
- Height and weight are set with plus and minus buttons rather than typed, so the app cannot receive a negative number or a typo. Height runs 100 to 250 cm and weight 20 to 300 kg, and both buttons stop at the limits.
- The calculate button checks the form first: if the name, the date of birth or the gender is missing, it shows a short message and stays on the form instead of crashing or dividing by zero.
- The result page gives the BMI number, the category (under weight, normal weight, over weight, obesity), a sentence explaining the number and a paragraph of advice for that range.
- Layout built to hold on small phones: the form scrolls, spacing is relative, and the result page does not cut off.

## Tech stack

- Flutter and Dart (SDK `^3.12.2`)
- No third-party packages. `cupertino_icons` is the only added dependency and it ships with Flutter.
- No backend, no storage, no permissions.

## How it is built

- `lib/main.dart` sets the theme and opens the welcome page.
- `lib/pages/welcome_page.dart` is the entry screen: an illustration on top and an introduction with the button that starts the form.
- `lib/pages/bmi_form_page.dart` holds all the input state (name, birth date, gender, height, weight) in one `StatefulWidget`, validates it in `calculateBmi()`, converts height from centimetres to metres and applies the BMI formula `weight / (height * height)`.
- `lib/pages/result_page.dart` is a stateless page that receives the values and derives the category, the explanation and the advice from the number, so there is no logic in the widgets.

## Run it

```
flutter pub get
flutter run
```

No API keys, no setup steps. It runs on an emulator or a phone as it is.

## Known gaps

- The welcome page and the gender cards load `assets/images/welcome.png`, `male.png` and `female.png`, but `pubspec.yaml` has no `assets:` section and the images in the repo sit under `lib/assets/images/` with different names. As committed, those image slots render empty. Moving the images to `assets/images/` and adding the folder to `pubspec.yaml` fixes it.
- The app does not save past results. Every calculation starts fresh.
- No tests yet.
