# cordova-plugin-screenguard

Blocks screenshots and screen recording on sensitive screens in OutSystems mobile apps.
No events, no extra UI: call enable when the screen opens, disable when it closes.

| Platform | Screenshots | Screen recording / mirroring | App switcher |
|----------|-------------|------------------------------|--------------|
| Android  | Blocked (FLAG_SECURE) | Blocked | Hidden |
| iOS      | Captured image is blank (secure text field layer) | Blank | Hidden + blurred |

iOS note: uses undocumented UIKit layer behavior. Re-test on each new iOS version.

## JS API
```js
cordova.plugins.ScreenGuard.enable(ok, err);
cordova.plugins.ScreenGuard.disable(ok, err);
cordova.plugins.ScreenGuard.isEnabled(function (v) {}, err);
```

## OutSystems extensibility configuration
```json
{
  "plugin": {
    "url": "https://github.com/<you>/cordova-plugin-screenguard.git#1.1.0"
  }
}
```
