#import <Foundation/Foundation.h>
#import <Metal/Metal.h>
int main(void) {
  @autoreleasepool {
    id<MTLDevice> d = MTLCreateSystemDefaultDevice();
    printf("default device: %s\n", d ? [[d name] UTF8String] : "NIL");
    NSArray *all = MTLCopyAllDevices();
    printf("all devices: %lu\n", (unsigned long)[all count]);
    if (d) {
      for (int f = 1001; f <= 1009; f++)
        printf("supportsFamily %d: %d\n", f, (int)[d supportsFamily:(MTLGPUFamily)f]);
      printf("iOS_GPUFamily2_v1: %d\n", (int)[d supportsFeatureSet:MTLFeatureSet_iOS_GPUFamily2_v1]);
    }
  }
  return 0;
}
