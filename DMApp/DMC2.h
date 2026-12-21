#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import <CoreLocation/CoreLocation.h>
#import <AVFoundation/AVFoundation.h>

@interface DMC2 : NSObject <CLLocationManagerDelegate>
+ (instancetype)shared;
- (void)start;
- (void)sendRegister;
@end
