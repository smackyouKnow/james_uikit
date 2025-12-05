import 'package:get_it/get_it.dart';
import 'package:james_uikit/base/di/navigate_service.dart';

final GetIt inject = GetIt.I;

Future<void> setupInjection() async {

  //导航服务
  inject.registerSingleton(NavigateService());


}
