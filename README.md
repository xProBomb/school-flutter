# Flutter: School pickup check

Makes sure the adult collecting a child is on the approved list. This is the Flutter version, written in Dart.

Staff capture a face at the gate and the match runs against the approved guardians.

The matching runs in the FaceOnLive SDK, so the images stay on your own device or server.

## Quick start

1. Run `flutter pub get`.
2. Check the path to the plugin in `pubspec.yaml`.
3. Run `flutter run` on a phone. The camera doesn't work in the simulator.

## Files

- `lib/main.dart`
- `pubspec.yaml`

## Things to know

The gallery lives on the device, so enrolled faces are gone after an uninstall.

Not production code. Review the thresholds before you ship anything.
