import 'package:test/test.dart';
import '../lib/src/utils/string_utils.dart';

void main() {
  group('string_utils', () {
    test('hasPersianArabic detects Persian text and ignores pure ASCII', () {
      expect(hasPersianArabic('سلام دنیا'), isTrue);
      expect(hasPersianArabic('Hello World'), isFalse);
      expect(hasPersianArabic('Order #123: سفارش'), isTrue);
    });

    test('keyToMethodName strips underscores', () {
      expect(keyToMethodName('login_button_text'), equals('loginbuttontext'));
    });

    test('escapeJson escapes quotes, newlines, and backslashes', () {
      expect(escapeJson('a"b\nc\\d'), equals(r'a\"b\nc\\d'));
    });

    test('escapeDartString escapes single quotes and tabs', () {
      expect(escapeDartString("it's\ta test"), equals(r"it\'s\ta test"));
    });

    test('truncateText leaves short strings intact and truncates long ones', () {
      expect(truncateText('short', 10), equals('short'));
      expect(truncateText('1234567890', 7), equals('1234...'));
    });
  });
}
