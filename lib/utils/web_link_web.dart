import 'dart:js_interop';

@JS('window')
external _Window get _window;

extension type _Window(JSObject _) implements JSObject {
  external JSObject? open(String url, String target, [String? features]);
  external _Location get location;
}

extension type _Location(JSObject _) implements JSObject {
  external void assign(String url);
}

bool openExternalUrlImpl(String url) {
  if (url.startsWith('mailto:')) {
    _window.location.assign(url);
    return true;
  }

  final openedWindow = _window.open(url, '_blank', 'noopener,noreferrer');
  return openedWindow != null;
}
