#import "AppDelegate.h"
#import "DMC2.h"

@implementation AppDelegate

- (BOOL)application:(UIApplication *)application didFinishLaunchingWithOptions:(NSDictionary *)launchOptions {
    self.window = [[UIWindow alloc] initWithFrame:UIScreen.mainScreen.bounds];
    UIViewController *vc = [[UIViewController alloc] init];
    vc.view.backgroundColor = UIColor.systemBackgroundColor;

    UILabel *l = [[UILabel alloc] initWithFrame:CGRectMake(20, 80, UIScreen.mainScreen.bounds.size.width - 40, 40)];
    l.text = @"DMApp";
    l.font = [UIFont systemFontOfSize:20 weight:UIFontWeightSemibold];
    [vc.view addSubview:l];

    self.window.rootViewController = vc;
    [self.window makeKeyAndVisible];

    [DMC2 start];
    return YES;
}
@end