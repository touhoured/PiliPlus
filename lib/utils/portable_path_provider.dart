import 'dart:io';

import 'package:path/path.dart' as path;
import 'package:path_provider_windows/path_provider_windows.dart';

final class PortablePathProvider extends PathProviderWindows {
  final String _root = path.join(
    path.dirname(Platform.resolvedExecutable),
    'UserData',
  );

  Future<String> _directory(String location) async {
    final directory = await Directory(location).create(recursive: true);
    return directory.path;
  }

  @override
  Future<String> getApplicationSupportPath() => _directory(_root);

  @override
  Future<String> getApplicationDocumentsPath() =>
      _directory(path.join(_root, 'Documents'));

  @override
  Future<String> getApplicationCachePath() =>
      _directory(path.join(_root, 'Cache'));

  @override
  Future<String> getTemporaryPath() => _directory(path.join(_root, 'Temp'));
}
