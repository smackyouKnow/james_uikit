import 'package:flutter/material.dart';

class NavigateService {
  final GlobalKey<NavigatorState> key = GlobalKey();

  String? currentRouteName;

  NavigatorState? get navigator => key.currentState;

  get pushNamed => navigator!.pushNamed;
  get push => navigator!.push;
  get popAndPushNamed => navigator!.popAndPushNamed;
  get popUntil => navigator!.popUntil;
  get pop => navigator!.pop;

  get popRoot => navigator!.popUntil(ModalRoute.withName('app_tabs'));
  // get popRoot => navigator!.popUntil((route) => route.isFirst);
}

