import 'package:jaspr/dom.dart';
import 'package:jaspr/server.dart';

import 'mark.dart';
import 'page.dart';
import 'stamp.dart';

/// The body of the page saying no page stands at the reader's path.
final class NotFoundPage extends StatelessComponent {
  /// The not-found page.
  const NotFoundPage({super.key});

  @override
  Component build(BuildContext context) => .fragment([
    main_(classes: 'not-found', [
      const p(classes: 'status', [Mark(.never), .text('404')]),
      const h1([
        .text('Nothing lives here'),
        span(classes: 'accent', [.text('.')]),
      ]),
      const p(classes: 'lead', [
        .text(
          "The page you were after isn't on lewis.software. It may have "
          'moved, or the link may have a typo.',
        ),
      ]),
      p(classes: 'back', [
        a(href: Page.home.path.value, [const .text('Back to the home page')]),
      ]),
    ]),
    const footer(classes: 'site-footer', [Stamp()]),
  ]);
}
