//
//  DOFakeTerminalViewController.m
//  DrBlace
//

#import "DOFakeTerminalViewController.h"
#import "DOSceneDelegate.h"

@interface DOFakeTerminalViewController ()
@property (nonatomic) UITextView *terminal;
@property (nonatomic) UIProgressView *progress;
@property (nonatomic) UIButton *doneButton;
@property (nonatomic) NSMutableAttributedString *text;
@property (nonatomic) NSArray<NSString *> *lines;
@property (nonatomic) NSUInteger index;
@end

@implementation DOFakeTerminalViewController

- (UIColor *)purple { return [UIColor colorWithRed:0.75 green:0.45 blue:1 alpha:1]; }

- (void)viewDidLoad
{
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor blackColor];

    UILabel *title = [[UILabel alloc] init];
    title.translatesAutoresizingMaskIntoConstraints = NO;
    title.text = @"DrBlace — root shell";
    title.font = [UIFont monospacedSystemFontOfSize:16 weight:UIFontWeightBold];
    title.textColor = [self purple];
    [self.view addSubview:title];

    self.progress = [[UIProgressView alloc] initWithProgressViewStyle:UIProgressViewStyleBar];
    self.progress.translatesAutoresizingMaskIntoConstraints = NO;
    self.progress.progressTintColor = [UIColor colorWithRed:0.6 green:0.2 blue:1 alpha:1];
    self.progress.trackTintColor = [UIColor colorWithWhite:0.15 alpha:1];
    [self.view addSubview:self.progress];

    self.terminal = [[UITextView alloc] init];
    self.terminal.translatesAutoresizingMaskIntoConstraints = NO;
    self.terminal.backgroundColor = [UIColor colorWithRed:0.04 green:0.0 blue:0.08 alpha:1];
    self.terminal.editable = NO;
    self.terminal.layer.cornerRadius = 12;
    self.terminal.layer.borderWidth = 1;
    self.terminal.layer.borderColor = [UIColor colorWithRed:0.45 green:0.15 blue:0.8 alpha:0.8].CGColor;
    [self.view addSubview:self.terminal];

    self.doneButton = [UIButton buttonWithType:UIButtonTypeSystem];
    self.doneButton.translatesAutoresizingMaskIntoConstraints = NO;
    [self.doneButton setTitle:@"Done" forState:UIControlStateNormal];
    self.doneButton.titleLabel.font = [UIFont systemFontOfSize:17 weight:UIFontWeightSemibold];
    [self.doneButton setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    self.doneButton.backgroundColor = [UIColor colorWithRed:0.45 green:0.15 blue:0.8 alpha:1];
    self.doneButton.layer.cornerRadius = 14;
    self.doneButton.alpha = 0;
    [self.doneButton addTarget:self action:@selector(close) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:self.doneButton];

    UILayoutGuide *g = self.view.safeAreaLayoutGuide;
    [NSLayoutConstraint activateConstraints:@[
        [title.topAnchor constraintEqualToAnchor:g.topAnchor constant:16],
        [title.leadingAnchor constraintEqualToAnchor:g.leadingAnchor constant:20],
        [self.progress.topAnchor constraintEqualToAnchor:title.bottomAnchor constant:12],
        [self.progress.leadingAnchor constraintEqualToAnchor:g.leadingAnchor constant:20],
        [self.progress.trailingAnchor constraintEqualToAnchor:g.trailingAnchor constant:-20],
        [self.terminal.topAnchor constraintEqualToAnchor:self.progress.bottomAnchor constant:12],
        [self.terminal.leadingAnchor constraintEqualToAnchor:g.leadingAnchor constant:16],
        [self.terminal.trailingAnchor constraintEqualToAnchor:g.trailingAnchor constant:-16],
        [self.terminal.bottomAnchor constraintEqualToAnchor:self.doneButton.topAnchor constant:-12],
        [self.doneButton.leadingAnchor constraintEqualToAnchor:g.leadingAnchor constant:20],
        [self.doneButton.trailingAnchor constraintEqualToAnchor:g.trailingAnchor constant:-20],
        [self.doneButton.bottomAnchor constraintEqualToAnchor:g.bottomAnchor constant:-16],
        [self.doneButton.heightAnchor constraintEqualToConstant:50],
    ]];

    self.text = [[NSMutableAttributedString alloc] init];
    NSString *model = [[UIDevice currentDevice] model];
    NSString *ios = [[UIDevice currentDevice] systemVersion];
    self.lines = @[
        @"$drblace --jailbreak",
        [NSString stringWithFormat:@"DrBlace 1.0 (by Dreyze) | %@ | iOS %@", model, ios],
        @"[i] probing kernel ...",
        @"[+] kernelcache: /System/Library/Caches/com.apple.kernelcaches/kernelcache",
        @"[+] kernel base   = 0xfffffff007004000",
        @"[+] kernel slide  = 0x000000000a3f8000",
        @"[+] allproc       = 0xfffffff0079a4d38",
        @"[+] kernproc      = 0xfffffff0079a8e10",
        @"[i] running exploit chain",
        @"    stage 1/4: heap grooming ........ 4096 objects",
        @"    stage 2/4: trigger .............. ok",
        @"    stage 3/4: physical read/write .. ok",
        @"    stage 4/4: kernel r/w ........... ok",
        @"[+] kread64(kbase) = 0x0100000cfeedfacf",
        @"[i] patching security",
        @"    AMFI ........ patched",
        @"    PAC ......... bypassed",
        @"    PPL ......... bypassed",
        @"    sandbox ..... escaped",
        @"$id",
        @"uid=0(root) gid=0(wheel) groups=0(wheel),1(daemon),2(kmem)",
        @"$uname -a",
        [NSString stringWithFormat:@"Darwin %@ 23.5.0 Darwin Kernel Version 23.5.0: RELEASE_ARM64_T8101 iPhone14,5 arm64", [[UIDevice currentDevice] name]],
        @"$mount -uw /private/preboot",
        @"$tar -xf bootstrap.tar.zst -C /var/jb",
        @"    extracting ... 12%",
        @"    extracting ... 47%",
        @"    extracting ... 83%",
        @"    extracting ... 100%",
        @"[+] 2418 files written to /var/jb",
        @"$dpkg --configure -a",
        @"Setting up libroot (1.0.0) ...",
        @"Setting up ellekit (1.1.3) ...",
        @"Setting up sileo (2.5.1) ...",
        @"$ldrestart",
        @"[i] rebooting userspace ...",
        @"",
        @"[+] DONE. device is jailbroken.",
        @"*** JAILBROKEN (simulation) ***",
    ];
    self.index = 0;
    [self scheduleNext];
}

- (void)scheduleNext
{
    if (self.index >= self.lines.count) {
        [self.progress setProgress:1 animated:YES];
        [UIView animateWithDuration:0.4 animations:^{ self.doneButton.alpha = 1; }];
        return;
    }
    NSString *next = self.lines[self.index];
    NSTimeInterval delay = [next hasPrefix:@"$"] ? 0.9 : 0.08 + (arc4random_uniform(35) / 100.0);
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(delay * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [self printLine:self.lines[self.index]];
        self.index++;
        [self.progress setProgress:(float)self.index / self.lines.count animated:YES];
        [self scheduleNext];
    });
}

- (void)printLine:(NSString *)line
{
    UIColor *color = [UIColor colorWithRed:0.8 green:0.7 blue:0.9 alpha:1];
    if ([line hasPrefix:@"$"]) line = [@"root@iPhone:~# " stringByAppendingString:[line substringFromIndex:1]];
    if ([line hasPrefix:@"[+]"]) color = [UIColor colorWithRed:0.4 green:1 blue:0.6 alpha:1];
    else if ([line hasPrefix:@"root@"] || [line hasPrefix:@"***"]) color = [self purple];
    NSDictionary *attrs = @{NSFontAttributeName: [UIFont monospacedSystemFontOfSize:13 weight:UIFontWeightRegular],
                            NSForegroundColorAttributeName: color};
    [self.text appendAttributedString:[[NSAttributedString alloc] initWithString:[line stringByAppendingString:@"\n"] attributes:attrs]];
    self.terminal.attributedText = self.text;
    [self.terminal scrollRangeToVisible:NSMakeRange(self.terminal.text.length, 0)];
}

- (void)close
{
    [DOSceneDelegate relaunch];
}

- (UIStatusBarStyle)preferredStatusBarStyle { return UIStatusBarStyleLightContent; }

@end
