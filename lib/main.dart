import 'package:face_recognition_sdk/face_recognition_sdk.dart';

// School pickup check. Activate once, then identify a photo against the local gallery.
const license = 'PUT_YOUR_KEY_HERE'; // don't commit this

Future<String> run(String photo) async {
  await FaceEngine.instance.start(license);
  if (!FaceEngine.instance.isReady) return FaceEngine.instance.stateMessage;

  final gallery = await FaceGallery.open();
  final out = await gallery.identify(photo, FaceLimits.standard, livenessOn: true);
  if (out is IdentifyDone) {
    final best = out.result.primary?.best;
    return best == null ? 'no match' : best.name;
  }
  return 'rejected';
}

void main() async {
  print(await run('/path/to/photo.jpg'));
}
