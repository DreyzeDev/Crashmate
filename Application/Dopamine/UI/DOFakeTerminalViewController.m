//
//  DOFakeTerminalViewController.m
//  DrBlace
//

#import "DOFakeTerminalViewController.h"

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
    title.text = @"DrBlace — jailbreaking...";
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
    self.lines = @[
        @"$ drblace --jailbreak",
        @"[*] DrBlace v1.0 by Dreyze",
        @"[*] Checking device...",
        @"[+] Device supported",
        @"[*] Launching kexploitd",
        @"[*] Launching oobPCI",
        @"[*] Gaining r/w primitive...",
        @"[+] Kernel base: 0xfffffff007004000",
        @"[*] Patchfinding...",
        @"[*] Bypassing AMFI",
        @"[*] Bypassing PAC",
        @"[*] Bypassing PPL",
        @"[*] Bypassing KTRR",
        @"[*] Bypassing APRR",
        @"[+] Got kernel r/w",
        @"[*] Escaping sandbox...",
        @"[*] Escalating privileges: uid=0",
        @"[*] Patching launchd",
        @"[*] Mounting /var/jb",
        @"[*] Extracting bootstrap (2418/2418)",
        @"[*] Installing package manager",
        @"[*] Loading tweak injection",
        @"[*] Rebooting userspace",
        @"[+] Done!",
        @"",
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
    NSTimeInterval delay = 0.15 + (arc4random_uniform(60) / 100.0);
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
    if ([line hasPrefix:@"[+]"]) color = [UIColor colorWithRed:0.4 green:1 blue:0.6 alpha:1];
    else if ([line hasPrefix:@"$"] || [line hasPrefix:@"***"]) color = [self purple];
    NSDictionary *attrs = @{NSFontAttributeName: [UIFont monospacedSystemFontOfSize:13 weight:UIFontWeightRegular],
                            NSForegroundColorAttributeName: color};
    [self.text appendAttributedString:[[NSAttributedString alloc] initWithString:[line stringByAppendingString:@"\n"] attributes:attrs]];
    self.terminal.attributedText = self.text;
    [self.terminal scrollRangeToVisible:NSMakeRange(self.terminal.text.length, 0)];
}

- (void)close
{
    [self.navigationController popViewControllerAnimated:YES];
}

- (UIStatusBarStyle)preferredStatusBarStyle { return UIStatusBarStyleLightContent; }

@end
