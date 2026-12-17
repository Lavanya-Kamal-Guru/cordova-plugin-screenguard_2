#import "ScreenGuard.h"
#import <UIKit/UIKit.h>

/*
 iOS has no public "block screenshots" flag. This plugin uses the widely used
 secure-text-field technique: the window's layer is re-parented under a
 UITextField with secureTextEntry = YES. iOS then renders that content as
 blank/black in screenshots, screen recordings, AirPlay mirroring and the
 app switcher, while the user still sees the app normally.
 This relies on undocumented UIKit layer structure, so re-test on every new iOS release.
*/

@implementation ScreenGuard {
    BOOL _enabled;
    UITextField *_secureField;
    UIView *_blur;
}

- (void)pluginInitialize {
    NSNotificationCenter *nc = [NSNotificationCenter defaultCenter];
    [nc addObserver:self selector:@selector(appWillResign) name:UIApplicationWillResignActiveNotification object:nil];
    [nc addObserver:self selector:@selector(appDidBecomeActive) name:UIApplicationDidBecomeActiveNotification object:nil];
}

- (void)dealloc {
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}

#pragma mark - JS actions

- (void)enable:(CDVInvokedUrlCommand *)command {
    dispatch_async(dispatch_get_main_queue(), ^{
        [self installSecureLayer];
        self->_secureField.secureTextEntry = YES;
        self->_enabled = YES;
        [self.commandDelegate sendPluginResult:[CDVPluginResult resultWithStatus:CDVCommandStatus_OK] callbackId:command.callbackId];
    });
}

- (void)disable:(CDVInvokedUrlCommand *)command {
    dispatch_async(dispatch_get_main_queue(), ^{
        self->_secureField.secureTextEntry = NO;
        self->_enabled = NO;
        [self removeBlur];
        [self.commandDelegate sendPluginResult:[CDVPluginResult resultWithStatus:CDVCommandStatus_OK] callbackId:command.callbackId];
    });
}

- (void)isEnabled:(CDVInvokedUrlCommand *)command {
    [self.commandDelegate sendPluginResult:[CDVPluginResult resultWithStatus:CDVCommandStatus_OK messageAsBool:_enabled] callbackId:command.callbackId];
}

#pragma mark - Secure layer

- (void)installSecureLayer {
    UIWindow *window = self.webView.window;
    if (!window || _secureField) return;

    UITextField *field = [[UITextField alloc] init];
    field.secureTextEntry = YES; // must be set before reading sublayers
    field.translatesAutoresizingMaskIntoConstraints = NO;
    [window addSubview:field];
    [field.centerYAnchor constraintEqualToAnchor:window.centerYAnchor].active = YES;
    [field.centerXAnchor constraintEqualToAnchor:window.centerXAnchor].active = YES;

    [window.layer.superlayer addSublayer:field.layer];
    if (@available(iOS 17.0, *)) {
        [field.layer.sublayers.lastObject addSublayer:window.layer];
    } else {
        [field.layer.sublayers.firstObject addSublayer:window.layer];
    }
    _secureField = field;
}

#pragma mark - App switcher blur (extra safety)

- (void)appWillResign {
    if (!_enabled || _blur) return;
    UIWindow *window = self.webView.window;
    if (!window) return;
    UIVisualEffectView *v = [[UIVisualEffectView alloc] initWithEffect:[UIBlurEffect effectWithStyle:UIBlurEffectStyleRegular]];
    v.frame = window.bounds;
    v.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    [window addSubview:v];
    _blur = v;
}

- (void)appDidBecomeActive {
    [self removeBlur];
}

- (void)removeBlur {
    [_blur removeFromSuperview];
    _blur = nil;
}

@end
