import 'dart:io';

import 'package:path/path.dart' as ph;
import 'package:test/test.dart';
import 'package:wfile/wfile.dart';
import 'package:xml/xml.dart';

void main() {
  group('FilesystemBroker Text', () {
    final outputPath = ph.join('_output', 'filesystem_broker_test', 'text');
    final broker = TextFilesystemBroker(outputPath);

    const key = '1.txt';
    const value = 'Some\nmultiline text\n\t1234567890  ';

    setUp(() {
      broker.clear();
      expect(broker.exists(key), isFalse);
    });

    broker.clear();

    test('Write and read', () {
      // write
      broker.write(key, value);
      expect(File(ph.join(outputPath, key)).existsSync(), isTrue);

      // read
      final r = broker.read(key);
      expect(r, value);
    });

    test('Reading a not exists key', () {
      final r = broker.read('some_not_exists_key');
      expect(r, isNull);
    });
  });

  group('FilesystemBroker XML', () {
    test('pretty output uses newline characters instead of literal /r/n', () {
      final outputPath = ph.join('_output', 'filesystem_broker_test', 'xml');
      final broker = XmlFilesystemBroker(outputPath, pretty: true);
      addTearDown(() => broker.clear());
      broker.clear();
      final xml = XmlDocument.parse('<root><child/></root>');

      broker.write('document.xml', xml);

      final written = File(ph.join(outputPath, 'document.xml'))
          .readAsStringSync();
      expect(written, isNot(contains('/r/n')));
      expect(written, contains('\r\n'));
    });
  });
}
