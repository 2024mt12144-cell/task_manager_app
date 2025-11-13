import 'package:parse_server_sdk_flutter/parse_server_sdk_flutter.dart';

Future<void> initParse() async {
  const keyApplicationId = 'YkkGC1H5WQ8Jd0i5kTnn8ooiUWMdNOMuNjxuWha4';
  const keyClientKey = 'rDCyKKg57QFy2gyRWZXQnbBLJBySl4kcPacPuTlN';
  const keyParseServerUrl = 'https://parseapi.back4app.com';

  await Parse().initialize(
    keyApplicationId,
    keyParseServerUrl,
    clientKey: keyClientKey,
    autoSendSessionId: true,
  );
}
