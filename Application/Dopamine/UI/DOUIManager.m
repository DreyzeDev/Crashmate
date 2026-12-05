//
//  DOUIManager.m
//  Dopamine
//

#import "DOUIManager.h"

@implementation DOUIManager

+ (instancetype)sharedInstance
{
    static DOUIManager *sharedInstance = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        sharedInstance = [[DOUIManager alloc] init];
    });
    return sharedInstance;
}

- (id)init
{
    if (self = [super init]) {
        _preferenceManager = [DOPreferenceManager sharedManager];
        _logRecord = [NSMutableArray new];
        _logLock = [NSLock new];
    }
    return self;
}

- (BOOL)isDebug { return NO; }

- (void)sendLog:(NSString*)log debug:(BOOL)debug update:(BOOL)update
{
    if (!self.logView || !log) return;
    [_logLock lock];
    [self.logRecord addObject:log];
    if (debug && self.logView.class != DODebugLogView.class) { [_logLock unlock]; return; }
    if (update) {
        if ([self.logView respondsToSelector:@selector(updateLog:)]) [self.logView updateLog:log];
    } else {
        [self.logView showLog:log];
    }
    [_logLock unlock];
}

- (void)sendLog:(NSString*)log debug:(BOOL)debug { [self sendLog:log debug:debug update:NO]; }

- (void)completeJailbreak { [self.logView didComplete]; }

- (void)shareLogRecordFromView:(UIView *)sourceView
{
    if (self.logRecord.count == 0) return;
    UIActivityViewController *vc = [[UIActivityViewController alloc] initWithActivityItems:@[[self.logRecord componentsJoinedByString:@"\n"]] applicationActivities:nil];
    vc.popoverPresentationController.sourceView = sourceView;
    [[UIApplication sharedApplication].keyWindow.rootViewController presentViewController:vc animated:YES completion:nil];
}

- (NSString *)appVersion
{
    return [[NSBundle mainBundle] objectForInfoDictionaryKey:@"CFBundleShortVersionString"] ?: @"1.0";
}

- (NSString *)localizedStringForKey:(NSString*)key
{
    NSString *candidate = NSLocalizedString(key, nil);
    if ([candidate isEqualToString:key]) {
        if (!_fallbackLocalizations) {
            _fallbackLocalizations = [NSDictionary dictionaryWithContentsOfFile:[[NSBundle mainBundle].bundlePath stringByAppendingPathComponent:@"en.lproj/Localizable.strings"]];
        }
        candidate = _fallbackLocalizations[key];
        if (!candidate) candidate = key;
    }
    return candidate;
}

@end

NSString *DOLocalizedString(NSString *key)
{
    return [[DOUIManager sharedInstance] localizedStringForKey:key];
}
