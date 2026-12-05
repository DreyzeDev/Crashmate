//
//  DOSettingsController.h
//  Dopamine
//

#import <UIKit/UIKit.h>
#import <Preferences/PSListController.h>
#import <Preferences/PSSpecifier.h>
#import "DOPSListController.h"

NS_ASSUME_NONNULL_BEGIN

@interface DOSettingsController : DOPSListController
{
    NSString *_lastKnownTheme;
}

@end

NS_ASSUME_NONNULL_END
