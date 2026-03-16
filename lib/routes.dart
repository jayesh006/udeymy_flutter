import 'package:flutter/material.dart';
import 'package:udeymy/common/blog.dart';
import 'package:udeymy/mobile/about_mobile.dart';

import 'package:udeymy/mobile/contact_mobile.dart';
import 'package:udeymy/mobile/landing_page_mobile.dart';
import 'package:udeymy/mobile/works_mobile.dart';
import 'package:udeymy/web/about_web.dart';

import 'package:udeymy/web/contact_web.dart';
import 'package:udeymy/web/landing_page_web.dart';
import 'package:udeymy/web/works_web.dart';

class Routes {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/':
        return MaterialPageRoute(
          builder:
              (_) => LayoutBuilder(
                builder: (context, constraints) {
                  if (constraints.maxWidth > 800) {
                    return LandingPageWeb();
                  } else {
                    return LandingPageMobile();
                  }
                },
              ),
          settings: settings,
        );

      case "/contact":
        return MaterialPageRoute(
          builder:
              (_) => LayoutBuilder(
                builder: (context, constraints) {
                  if (constraints.maxWidth > 800) {
                    return ContactWeb();
                  } else {
                    return ContactMobile();
                  }
                },
              ),
          settings: settings,
        );

      case "/about":
        return MaterialPageRoute(
          builder:
              (_) => LayoutBuilder(
                builder: (context, constraints) {
                  if (constraints.maxWidth > 800) {
                    return AboutWeb();
                  } else {
                    return AboutMobile();
                  }
                },
              ),
          settings: settings,
        );

      case "/blog":
        return MaterialPageRoute(
          builder:
              (_) => Blog(),
          settings: settings
        );

      case "/works":
        return MaterialPageRoute(
          builder:
              (_) => LayoutBuilder(
            builder: (context, constraints) {
              if (constraints.maxWidth > 800) {
                return WorksWeb(
                );
              } else {
                return WorksMobile();
              }
            },
          ),
          settings: settings
        );

      default:
        return MaterialPageRoute(
          builder:
              (_) => LayoutBuilder(
                builder: (context, constraints) {
                  if (constraints.maxWidth > 800) {
                    return LandingPageWeb();
                  } else
                    return LandingPageMobile();
                },
              ),
          settings: settings,
        );
    }
  }
}
