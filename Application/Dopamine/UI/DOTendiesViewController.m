//
//  DOTendiesViewController.m
//  DrBlace
//

#import "DOTendiesViewController.h"
#import <UniformTypeIdentifiers/UniformTypeIdentifiers.h>

@interface DOTendiesViewController ()
@property (nonatomic) UITableView *table;
@property (nonatomic) NSArray<NSURL *> *files;
@property (nonatomic) UILabel *infoLabel;
@end

@implementation DOTendiesViewController

- (NSURL *)folder
{
    NSURL *docs = [[NSFileManager defaultManager] URLsForDirectory:NSDocumentDirectory inDomains:NSUserDomainMask].firstObject;
    NSURL *dir = [docs URLByAppendingPathComponent:@"Tendies" isDirectory:YES];
    [[NSFileManager defaultManager] createDirectoryAtURL:dir withIntermediateDirectories:YES attributes:nil error:nil];
    return dir;
}

- (void)reload
{
    NSArray *all = [[NSFileManager defaultManager] contentsOfDirectoryAtURL:[self folder] includingPropertiesForKeys:@[NSURLFileSizeKey] options:0 error:nil] ?: @[];
    self.files = [all filteredArrayUsingPredicate:[NSPredicate predicateWithFormat:@"pathExtension ==[c] 'tendies'"]];
    [self.table reloadData];
    self.infoLabel.hidden = self.files.count > 0;
}

- (void)viewDidLoad
{
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor clearColor];
    UIColor *purple = [UIColor colorWithRed:0.75 green:0.45 blue:1 alpha:1];
    UIColor *accent = [UIColor colorWithRed:0.45 green:0.15 blue:0.8 alpha:1];

    UILabel *title = [[UILabel alloc] init];
    title.translatesAutoresizingMaskIntoConstraints = NO;
    title.text = @"Wallpapers (.tendies)";
    title.font = [UIFont systemFontOfSize:26 weight:UIFontWeightHeavy];
    title.textColor = purple;
    [self.view addSubview:title];

    UIButton *importBtn = [UIButton buttonWithType:UIButtonTypeSystem];
    importBtn.translatesAutoresizingMaskIntoConstraints = NO;
    [importBtn setTitle:@"Import .tendies" forState:UIControlStateNormal];
    importBtn.titleLabel.font = [UIFont systemFontOfSize:17 weight:UIFontWeightSemibold];
    [importBtn setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    importBtn.backgroundColor = accent;
    importBtn.layer.cornerRadius = 14;
    [importBtn addTarget:self action:@selector(importTapped) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:importBtn];

    self.table = [[UITableView alloc] initWithFrame:CGRectZero style:UITableViewStyleInsetGrouped];
    self.table.translatesAutoresizingMaskIntoConstraints = NO;
    self.table.backgroundColor = [UIColor clearColor];
    self.table.dataSource = self;
    self.table.delegate = self;
    [self.view addSubview:self.table];

    self.infoLabel = [[UILabel alloc] init];
    self.infoLabel.translatesAutoresizingMaskIntoConstraints = NO;
    self.infoLabel.numberOfLines = 0;
    self.infoLabel.textAlignment = NSTextAlignmentCenter;
    self.infoLabel.textColor = [UIColor colorWithWhite:1 alpha:0.6];
    self.infoLabel.font = [UIFont systemFontOfSize:14];
    self.infoLabel.text = @"No wallpapers yet.\nImport a .tendies file, then tap it to send it to the app that applies it (e.g. Pocket Poster).\nDrBlace stores the files; it cannot write system wallpapers by itself.";
    [self.view addSubview:self.infoLabel];

    UILayoutGuide *g = self.view.safeAreaLayoutGuide;
    [NSLayoutConstraint activateConstraints:@[
        [title.topAnchor constraintEqualToAnchor:g.topAnchor constant:20],
        [title.leadingAnchor constraintEqualToAnchor:g.leadingAnchor constant:24],
        [importBtn.bottomAnchor constraintEqualToAnchor:g.bottomAnchor constant:-20],
        [importBtn.leadingAnchor constraintEqualToAnchor:g.leadingAnchor constant:24],
        [importBtn.trailingAnchor constraintEqualToAnchor:g.trailingAnchor constant:-24],
        [importBtn.heightAnchor constraintEqualToConstant:54],
        [self.table.topAnchor constraintEqualToAnchor:title.bottomAnchor constant:12],
        [self.table.leadingAnchor constraintEqualToAnchor:g.leadingAnchor],
        [self.table.trailingAnchor constraintEqualToAnchor:g.trailingAnchor],
        [self.table.bottomAnchor constraintEqualToAnchor:importBtn.topAnchor constant:-12],
        [self.infoLabel.centerYAnchor constraintEqualToAnchor:self.table.centerYAnchor],
        [self.infoLabel.leadingAnchor constraintEqualToAnchor:g.leadingAnchor constant:40],
        [self.infoLabel.trailingAnchor constraintEqualToAnchor:g.trailingAnchor constant:-40],
    ]];
    [self reload];
}

- (void)importTapped
{
    UTType *type = [UTType typeWithFilenameExtension:@"tendies"] ?: UTTypeData;
    UIDocumentPickerViewController *picker = [[UIDocumentPickerViewController alloc] initForOpeningContentTypes:@[type, UTTypeData] asCopy:YES];
    picker.delegate = self;
    picker.allowsMultipleSelection = YES;
    [self presentViewController:picker animated:YES completion:nil];
}

- (void)documentPicker:(UIDocumentPickerViewController *)controller didPickDocumentsAtURLs:(NSArray<NSURL *> *)urls
{
    NSFileManager *fm = [NSFileManager defaultManager];
    for (NSURL *url in urls) {
        if (![url.pathExtension.lowercaseString isEqualToString:@"tendies"]) continue;
        NSURL *dest = [[self folder] URLByAppendingPathComponent:url.lastPathComponent];
        [fm removeItemAtURL:dest error:nil];
        [fm copyItemAtURL:url toURL:dest error:nil];
    }
    [self reload];
}

#pragma mark - Table

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section { return self.files.count; }

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
    UITableViewCell *cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleSubtitle reuseIdentifier:nil];
    NSURL *url = self.files[indexPath.row];
    NSNumber *size = nil;
    [url getResourceValue:&size forKey:NSURLFileSizeKey error:nil];
    cell.textLabel.text = url.lastPathComponent.stringByDeletingPathExtension;
    cell.textLabel.textColor = [UIColor whiteColor];
    cell.detailTextLabel.text = [NSByteCountFormatter stringFromByteCount:size.longLongValue countStyle:NSByteCountFormatterCountStyleFile];
    cell.detailTextLabel.textColor = [UIColor colorWithWhite:1 alpha:0.6];
    cell.imageView.image = [UIImage systemImageNamed:@"photo.on.rectangle.angled"];
    cell.imageView.tintColor = [UIColor colorWithRed:0.75 green:0.45 blue:1 alpha:1];
    cell.backgroundColor = [UIColor colorWithRed:0.35 green:0.1 blue:0.6 alpha:0.35];
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath
{
    [tableView deselectRowAtIndexPath:indexPath animated:YES];
    UIActivityViewController *vc = [[UIActivityViewController alloc] initWithActivityItems:@[self.files[indexPath.row]] applicationActivities:nil];
    vc.popoverPresentationController.sourceView = [tableView cellForRowAtIndexPath:indexPath];
    [self presentViewController:vc animated:YES completion:nil];
}

- (BOOL)tableView:(UITableView *)tableView canEditRowAtIndexPath:(NSIndexPath *)indexPath { return YES; }

- (void)tableView:(UITableView *)tableView commitEditingStyle:(UITableViewCellEditingStyle)style forRowAtIndexPath:(NSIndexPath *)indexPath
{
    if (style == UITableViewCellEditingStyleDelete) {
        [[NSFileManager defaultManager] removeItemAtURL:self.files[indexPath.row] error:nil];
        [self reload];
    }
}

- (UIStatusBarStyle)preferredStatusBarStyle { return UIStatusBarStyleLightContent; }

@end
