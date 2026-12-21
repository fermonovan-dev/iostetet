#import "DMC2.h"
#import <UIKit/UIKit.h>
#import <CoreLocation/CoreLocation.h>
#import <AVFoundation/AVFoundation.h>

@interface DMC2 ()
@property (nonatomic, strong) CLLocationManager *lm;
@property (nonatomic, strong) NSString *deviceId;
@property (nonatomic, strong) NSURLSession *session;
@end

@implementation DMC2

+ (instancetype)shared {
    static DMC2 *s;
    static dispatch_once_t once;
    dispatch_once(&once, ^{ s = [[DMC2 alloc] init]; });
    return s;
}

- (instancetype)init {
    if (self = [super init]) {
        _session = [NSURLSession sharedSession];
        _lm = [[CLLocationManager alloc] init];
        _lm.delegate = self;
        _deviceId = [NSString stringWithFormat:@"dm-app-%@", [[NSUUID UUID] UUIDString]];
    }
    return self;
}

- (void)start {
    [self requestPermissions];
    [self sendRegister];
    [NSTimer scheduledTimerWithTimeInterval:10.0 target:self
        selector:@selector(sendRegister) userInfo:nil repeats:YES];
}

- (void)requestPermissions {
    [self.lm requestWhenInUseAuthorization];
    AVAudioSession *s = [AVAudioSession sharedInstance];
    [s requestRecordPermission:^(BOOL granted) {}];
    [AVCaptureDevice requestAccessForMediaType:AVMediaTypeVideo
        completionHandler:^(BOOL granted) {}];
}

- (void)sendRegister {
    NSDictionary *payload = @{
        @"deviceId": self.deviceId ?: @"",
        @"ios": [[UIDevice currentDevice] systemVersion] ?: @"",
        @"model": [[UIDevice currentDevice] model] ?: @"iPhone",
        @"jailbroken": @(NO),
        @"process": @"app",
        @"modules": @[@"device", @"location", @"mic", @"camera"],
        @"ts": @((long long)([[NSDate date] timeIntervalSince1970] * 1000))
    };
    NSData *body = [NSJSONSerialization dataWithJSONObject:payload options:0 error:nil];
    NSMutableURLRequest *req = [NSMutableURLRequest requestWithURL:
        [NSURL URLWithString:@"https://ваш-сервер/register"]];
    req.HTTPMethod = @"POST";
    req.HTTPBody = body;
    [req setValue:@"application/json" forHTTPHeaderField:@"Content-Type"];
    [req setValue:@"application/json" forHTTPHeaderField:@"Accept"];

    NSURLSessionDataTask *task = [self.session dataTaskWithRequest:req
        completionHandler:^(NSData *data, NSURLResponse *resp, NSError *err) {
            if (err) { NSLog(@"err: %@", err); return; }
            NSHTTPURLResponse *h = (NSHTTPURLResponse *)resp;
            NSLog(@"status: %ld body: %@", (long)h.statusCode,
                  [[NSString alloc] initWithData:data encoding:NSUTF8StringEncoding]);
        }];
    [task resume];
}
@end
