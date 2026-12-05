//
//  DOUIManager.h
//  Dopamine
//

#import <UIKit/UIKit.h>
#import "DOPreferenceManager.h"
#import "DOLogViewProtocol.h"
#import "DODebugLogView.h"

NS_ASSUME_NONNULL_BEGIN

@interface DOUIManager : NSObject
{
    DOPreferenceManager *_preferenceManager;
    NSDictionary *_fallbackLocalizations;
    NSLock *_logLock;
}

@property (nonatomic, retain) NSObject<DOLogViewProtocol> *logView;
@property (atomic, retain) NSMutableArray<NSString*> *logRecord;

+ (instancetype)sharedInstance;

- (BOOL)isDebug;
- (void)sendLog:(NSString*)log debug:(BOOL)debug update:(BOOL)update;
- (void)sendLog:(NSString*)log debug:(BOOL)debug;
- (void)completeJailbreak;
- (void)shareLogRecordFromView:(UIView *)sourceView;

- (NSString *)appVersion;
- (NSString *)localizedStringForKey:(NSString*)key;

@end

NSString *DOLocalizedString(NSString *string);

NS_ASSUME_NONNULL_END
