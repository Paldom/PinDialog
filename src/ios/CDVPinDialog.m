#import "CDVPinDialog.h"

@implementation CDVPinDialog

- (void)prompt:(CDVInvokedUrlCommand*)command
{
    UIAlertController* alert = [UIAlertController alertControllerWithTitle:[command argumentAtIndex:1]
                                                                   message:[command argumentAtIndex:0]
                                                            preferredStyle:UIAlertControllerStyleAlert];

    [alert addTextFieldWithConfigurationHandler:^(UITextField* textField) {
        textField.secureTextEntry = YES;
        textField.keyboardType = UIKeyboardTypeNumberPad;
    }];

    // Weak, because the alert owns its buttons.
    __weak UIAlertController* weakAlert = alert;
    [[command argumentAtIndex:2] enumerateObjectsUsingBlock:^(NSString* label, NSUInteger index, BOOL* stop) {
        [alert addAction:[UIAlertAction actionWithTitle:label style:UIAlertActionStyleDefault handler:^(UIAlertAction* action) {
            NSDictionary* answer = @{
                @"buttonIndex": @(index + 1),
                @"input1": weakAlert.textFields.firstObject.text ?: @""
            };
            CDVPluginResult* result = [CDVPluginResult resultWithStatus:CDVCommandStatus_OK messageAsDictionary:answer];
            [self.commandDelegate sendPluginResult:result callbackId:command.callbackId];
        }]];
    }];

    UIViewController* presenter = self.viewController;
    while (presenter.presentedViewController && !presenter.presentedViewController.isBeingDismissed) {
        presenter = presenter.presentedViewController;
    }
    [presenter presentViewController:alert animated:YES completion:nil];
}

@end
