## 2.0.1

- fix : error when `currentDate` (by default today) is in a year outside `firstDate` and `lastDate`.
- fix : error when the first week begins in the year before `firstDate`.
- fix : wrong year when the week of `initialDate` begins in the previous year.

## 2.0.0

- **Breaking** : migrate from `package:flutter/material.dart` to `package:material_ui/material_ui.dart`. Requires Flutter 3.47 and Dart 3.13. See the migration section in the README.
- OK and Cancel buttons are bigger, on desktop and mobile.
- fix : `LocaleDataException` when the application has no localizations delegates.
- fix : duplicated day in the week when the daylight saving time changes.
- fix : the picker no longer changes `Intl.defaultLocale`, so the dates of the application keep their language.
- fix : overflow of the month and year on small screens.

## 1.1.6

- update dart sdk.
- fix : warning `Missing type annotation`.

## 1.1.5

- update dart sdk: ">=3.6.0 <4.0.0"
- update dependancy

## 1.1.4

- update dart sdk: ">=3.5.4 <4.0.0"
- update dependancy

## 1.1.3

- Add wasm support

## 1.1.2

- update dart sdk: '>=3.5.3 <4.0.0'
- update mockito package to ^5.4.4

## 1.1.1

- update dart sdk: '>=3.3.0 <4.0.0'
- update intl package to ^0.19.0

## 1.1.0

- Merge to stable version
- update dart sdk: '>=2.19.2 <4.0.0'
- update intl package to ^0.18.0
- update collection package to ^1.17.1

## 1.0.0

- Merge to stable version
- update dart sdk: '>=2.19.2 <3.0.0'
- update flutter: ">=3.0.0"

## 0.1.1

- Bug fix : Drag pehavious when last or first week reached

## 0.1.0

- add manual local
- Adding Vertical drag to move to next or previous week

## 0.0.1

Initial Release.
