#import <UIKit/UIKit.h>
#import <Metal/Metal.h>
@interface VC : UIViewController @end
@implementation VC
- (void)viewDidLoad {
  [super viewDidLoad];
  self.view.backgroundColor = UIColor.whiteColor;
  NSMutableString *s = [NSMutableString string];
  [s appendFormat:@"bundle: %@\nhome: %@\n", NSBundle.mainBundle.bundleIdentifier, NSHomeDirectory()];
  id<MTLDevice> d = MTLCreateSystemDefaultDevice();
  [s appendFormat:@"default device: %@\n", d ? d.name : @"NIL"];
  NSArray *all = MTLCopyAllDevices();
  [s appendFormat:@"all devices: %lu\n", (unsigned long)all.count];
  if (d) {
    for (int f = 1001; f <= 1009; f++)
      [s appendFormat:@"family %d: %d\n", f, (int)[d supportsFamily:(MTLGPUFamily)f]];
    [s appendFormat:@"iOS_GPUFamily2_v1: %d\n", (int)[d supportsFeatureSet:MTLFeatureSet_iOS_GPUFamily2_v1]];
  }
  CAMetalLayer *ml = [CAMetalLayer layer];
  [s appendFormat:@"CAMetalLayer device: %@\n", ml.device ? ml.device.name : @"nil"];
  [s writeToFile:@"/var/mobile/metalprobe.txt" atomically:YES encoding:NSUTF8StringEncoding error:nil];
  UILabel *l = [[UILabel alloc] initWithFrame:CGRectInset(self.view.bounds, 20, 60)];
  l.numberOfLines = 0; l.font = [UIFont monospacedSystemFontOfSize:20 weight:UIFontWeightRegular];
  l.textColor = UIColor.blackColor; l.text = s;
  l.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
  [self.view addSubview:l];
}
@end
@interface AD : UIResponder <UIApplicationDelegate> @property UIWindow *window; @end
@implementation AD
- (BOOL)application:(UIApplication *)a didFinishLaunchingWithOptions:(NSDictionary *)o {
  self.window = [[UIWindow alloc] initWithFrame:UIScreen.mainScreen.bounds];
  self.window.rootViewController = [VC new];
  [self.window makeKeyAndVisible];
  return YES;
}
@end
int main(int argc, char *argv[]) { @autoreleasepool { return UIApplicationMain(argc, argv, nil, NSStringFromClass([AD class])); } }
