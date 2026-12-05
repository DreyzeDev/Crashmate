//
//  DOUIManager.h
//  Dopamine
//

#import <UIKit/UIKit.h>
#import "DOPreferenceManager.h"

NS_ASSUME_NONNULL_BEGIN

@interface DOUIManager : NSObject
{
    DOPreferenceManager *_preferenceManager;
    NSDictionary *_fallbackLocalizations;
}

+ (instancetype)sharedInstance;

- (NSString *)appVersion;
- (NSString *)localizedStringForKey:(NSString*)key;

@end

NSString *DOLocalizedString(NSString *string);

NS_ASSUME_NONNULL_END
