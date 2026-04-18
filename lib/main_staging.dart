import 'package:mobydrive_jockey/app/app.dart';
import 'package:mobydrive_jockey/bootstrap.dart';

Future<void> main() async {
  await bootstrap(() => const App());
}
