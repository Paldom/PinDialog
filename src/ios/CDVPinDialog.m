//
//  CDVPinDialog.m
//  HelloWorld
//
//
//

#import "CDVPinDialog.h"

@implementation CDVPinDialog
    
- (void)prompt:(CDVInvokedUrlCommand*)command
{
    self.callbackId = command.callbackId;
    NSString* message = [command argumentAtIndex:0];
    NSString* title = [command argumentAtIndex:1];
    NSArray* buttons = [command argumentAtIndex:2];

    dispatch_async(dispatch_get_main_queue(), ^{
        UIAlertController* alert = [UIAlertController alertControllerWithTitle:title
            message:message preferredStyle:UIAlertControllerStyleAlert];
        [alert addTextFieldWithConfigurationHandler:^(UITextField* tf) {
            tf.secureTextEntry = YES;
            tf.keyboardType    = UIKeyboardTypeNumberPad;
        }];
        __weak UIAlertController* weakAlert = alert;  // avoid action-handler retain cycle
        for (NSUInteger n = 0; n < buttons.count; n++) {
            NSInteger oneBased = (NSInteger)n + 1;
            UIAlertActionStyle style = (n == buttons.count - 1)
                ? UIAlertActionStyleCancel : UIAlertActionStyleDefault;
            [alert addAction:[UIAlertAction actionWithTitle:buttons[n]
                style:style handler:^(UIAlertAction* a) {
                    NSString* value0 = weakAlert.textFields.firstObject.text;
                    NSDictionary* info = @{ @"buttonIndex": @(oneBased),
                                            @"input1": (value0 ?: [NSNull null]) };
                    CDVPluginResult* r = [CDVPluginResult
                        resultWithStatus:CDVCommandStatus_OK messageAsDictionary:info];
                    [self.commandDelegate sendPluginResult:r callbackId:self.callbackId];
                }]];
        }
        UIViewController* top = self.viewController;
        while (top.presentedViewController) top = top.presentedViewController;
        [top presentViewController:alert animated:YES completion:nil];
    });
}


@end
