import 'dart:io';

import 'package:flutter/material.dart';
import 'package:james_uikit/base/constant/lang_const.dart';
import 'package:james_uikit/base/di/inject_provider.dart';
import 'package:james_uikit/base/di/navigate_service.dart';


BuildContext? get globalContext => CwConfig.getGlobalContext();

const String KEY_LANG = "KEY_LANG";

class CwConfig {
  //全局context
  static BuildContext? _globalContext;

  //获取全局context
  static BuildContext? getGlobalContext() {
    // if(_globalContext != null){
    //   return _globalContext;
    // }
    _globalContext = inject<NavigateService>().navigator?.context;
    return _globalContext;
  }

  static reloadGlobalContext() {
    _globalContext = inject<NavigateService>().navigator?.context;
  }

  static late Directory temporaryDirectory;
  static late Directory supportDirectory;

  static String lang = 'en_US';
  // static String _lang = 'en_US';
  //
  // // 私有变量，禁止直接访问
  // static String get lang => _lang;
  //
  // static set lang(String value) {
  //   _lang = value;
  ////TODO 迁移SP和ISAR
  //   IsarUtils.setString(KEY_LANG, _lang);
  // }


  static String riseFallColorState = '0';


  static bool isChineseLang() {
    return CwConfig.lang.contains(LangConst.LANG_ZH_CN);
  }

  static bool isCNFont(){
    return isZH() || isZNTW() || isJap() ;
  }

  static bool isZH() {
    return CwConfig.lang.contains(LangConst.LANG_ZH_CN);
  }

  ///是否是繁体
  static bool isZNTW() {
    return CwConfig.lang.contains(LangConst.LANG_ZH_TW);
  }

  static bool isJap() {
    return CwConfig.lang.contains(LangConst.LANG_JA_JP);
  }

  static bool isRTL() {
    return CwConfig.lang.contains(LangConst.LANG_AR_AE);
  }

  /// 获取Zendesk拼接的语言
  static String getZendeskLang() {
    if (CwConfig.lang.contains(LangConst.LANG_ZH_CN)) {
      return "zh-cn";
    }
    if (CwConfig.lang.contains(LangConst.LANG_ZH_TW)) {
      return "zh-tw";
    }
    if (CwConfig.lang.contains(LangConst.LANG_TR_TR)) {
      return "tr";
    }
    if (CwConfig.lang.contains(LangConst.LANG_KO_KR)) {
      return "ko-kr";
    }
    if (CwConfig.lang.contains(LangConst.LANG_VI_VN)) {
      return "vi-vn";
    }
    if (CwConfig.lang.contains(LangConst.LANG_PT_PT)) {
      return "pt";
    }
    if (CwConfig.lang.contains(LangConst.LANG_RU_RU)) {
      return "ru";
    }
    if (CwConfig.lang.contains(LangConst.LANG_JA_JP)) {
      return "ja";
    }
    if (CwConfig.lang.contains(LangConst.LANG_FR_FR)) {
      return "fr";
    }
    if (CwConfig.lang.contains(LangConst.LANG_ES_ES)) {
      return "es";
    }
    if (CwConfig.lang.contains(LangConst.LANG_UK_UA)) {
      return "uk";
    }
    if (CwConfig.lang.contains(LangConst.LANG_EN_US)) {
      return "en-us";
    }
    if (CwConfig.lang.contains(LangConst.LANG_AR_AE)) {
      return "ar";
    }
    return "en-001";
  }

   Locale? getLocale() {
    if (lang.contains('_')) {
      var t = lang.split("_");
      return Locale(t[0], t[1]);
    }
    if (lang.contains('-')) {
      var t = lang.split("-");
      return Locale(t[0], t[1]);
    }
    return null;
  }
}