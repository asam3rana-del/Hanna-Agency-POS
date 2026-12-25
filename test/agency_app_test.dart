import 'package:ah_developer_kiryana_store/app_info.dart';
import 'package:ah_developer_kiryana_store/services/business_type.dart';
import 'package:flutter_test/flutter_test.dart';

/// Alag app: karobar poocha nahi jata, hamesha agency.
void main() {
  test('sirf agency', () async {
    expect(AppInfo.appId, 'com.hannasolutions.agency');
    expect(Business.fixed, isTrue);
    expect(await Business.load(), Business.agency);
    expect(Business.chosen, isTrue);
    await Business.adopt(Business.hardware);
    expect(Business.current, Business.agency);
    Business.notifier.value = '';
  });
}
