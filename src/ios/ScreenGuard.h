#import <Cordova/CDVPlugin.h>

@interface ScreenGuard : CDVPlugin
- (void)enable:(CDVInvokedUrlCommand *)command;
- (void)disable:(CDVInvokedUrlCommand *)command;
- (void)isEnabled:(CDVInvokedUrlCommand *)command;
@end
