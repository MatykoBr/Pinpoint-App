import 'package:go_router/go_router.dart';
import 'package:pinpoint/components/app_shell.dart';
import 'package:pinpoint/pages/contacts_page.dart';
import 'package:pinpoint/pages/map_page.dart';
import 'package:pinpoint/pages/settings_page.dart';

String normalizeIncomingUri(Uri u) {
  if (u.hasScheme) {
    return u.toString();
  }
  final isHttp = u.scheme == 'http' || u.scheme == 'https';
  if (isHttp) {
    final path = u.path.isEmpty ? '/' : u.path;
    return Uri(path: path, queryParameters: u.queryParameters.isEmpty ? null : u.queryParameters).toString();
  }
  final segments = <String>[];
  if (u.host.isNotEmpty) {
    segments.add(u.host);
  }
  segments.addAll(u.pathSegments.where((s) => s.isNotEmpty));
  final path = '/${segments.join('/')}';
  return Uri(path: path, queryParameters: u.queryParameters.isEmpty ? null : u.queryParameters).toString();
}

final appRouter = GoRouter(
  debugLogDiagnostics: true,
  initialLocation: '/map',
  redirect: (context, state) {
    final normalized = normalizeIncomingUri(state.uri);
    if (normalized != state.uri.toString()) {
      return normalized;
    }
    return null;
  },
  routes: [
    StatefulShellRoute.indexedStack(
      pageBuilder: (context, state, appShell) => NoTransitionPage(
        child: AppShell(appShell: appShell, state: state),
      ),
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
                path: '/map',
                name: 'map',
                builder: (context, state) => const MapPage(title: "Map"),
                routes: []
            ),
          ]
        ),
        StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/contacts',
                name: 'contacts',
                builder: (context, state) => const ContactsPage(title: "Contacts"),
              ),
            ]
        ),
        StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/settings',
                name: 'settings',
                builder: (context, state) => const SettingsPage(title: "Settings"),
              ),
            ]
        ),
      ]
    )
]);