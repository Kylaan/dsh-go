import 'package:dsh_app/update/update_config.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('a fork build obtains metadata and downloads from its own repository', () {
    final sources = defaultUpdateSources();
    expect(sources.feed, isNull);
    expect(sources.channel, isNull);
    final metadata = sources.metadataEndpoints().map((endpoint) => endpoint.url);
    expect(metadata, containsAll([githubLatestAsset('update.json'), githubLatestApi]));
    expect(metadata.every((uri) => uri.toString().contains('/$updateRepo/')), isTrue);
    final asset = githubReleaseAsset('v1.4.1-codex-preview.1', 'test.apk');
    expect(sources.downloadUrls([asset]).every((url) => url.url.toString().contains('/$updateRepo/')), isTrue);
  }, skip: updateRepo == 'ccch1mneyyy/dsh-go' ? 'Run with the fork build defines' : false);
}
