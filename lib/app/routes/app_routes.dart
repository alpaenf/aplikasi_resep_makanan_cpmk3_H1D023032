part of 'app_pages.dart';

abstract class Routes {
  Routes._();
  static const HOME = _Paths.HOME;
  static const DETAIL = _Paths.DETAIL;
  static const TIPS = _Paths.TIPS;
  static const ABOUT = _Paths.ABOUT;
  static const CONTACT = _Paths.CONTACT;
}

abstract class _Paths {
  _Paths._();
  static const HOME = '/home';
  static const DETAIL = '/detail';
  static const TIPS = '/tips';
  static const ABOUT = '/about';
  static const CONTACT = '/contact';
}
