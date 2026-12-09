#import "SceneDelegate.h"
#import <React/RCTBundleURLProvider.h>
#import <React/RCTReactNativeFactory.h>
#import <React/RCTLinkingManager.h>
#import <React/RCTDevMenu.h>

@interface SceneDelegate()
  @property (nonatomic, strong) RCTReactNativeFactory *reactNativeFactory;
@end

@implementation SceneDelegate

@synthesize window = _window;

- (void) scene:(UIScene *)scene willConnectToSession:(UISceneSession *)session options:(UISceneConnectionOptions *)connectionOptions
{
  UIWindowScene *windowScene;
  if ([scene isKindOfClass:[UIWindowScene class]]) {
    windowScene = (UIWindowScene *)scene;
  } else {
    return;
  }

  self.dependencyProvider = [RCTAppDependencyProvider new];
  _reactNativeFactory = [[RCTReactNativeFactory alloc] initWithDelegate: self];
  _window = [[UIWindow alloc] initWithWindowScene: windowScene];

#if DEBUG
  RCTDevMenuConfiguration* devMenuConfiguration = [[RCTDevMenuConfiguration alloc] initWithDevMenuEnabled: YES shakeGestureEnabled: YES keyboardShortcutsEnabled: YES];

  _reactNativeFactory.devMenuConfiguration = devMenuConfiguration;
#endif


  [_reactNativeFactory startReactNativeWithModuleName:@"DeviceRiskReactDemoApp" inWindow:self.window connectionOptions:connectionOptions];

  [_window makeKeyAndVisible];

}

- (void) scene:(UIScene *)scene openURLContexts:(NSSet<UIOpenURLContext *> *)URLContexts
{
  [RCTLinkingManager scene:scene openURLContexts:URLContexts];
}

- (void) scene:(UIScene *)scene continueUserActivity:(NSUserActivity *)userActivity
{
  [RCTLinkingManager scene:scene continueUserActivity:userActivity];
}

- (NSURL *)bundleURL
{
#if DEBUG
  return [RCTBundleURLProvider.sharedSettings jsBundleURLForBundleRoot:@"index"];
#else
  return [NSBundle.mainBundle URLForResource:@"main" withExtension:@"jsbundle"];
#endif
}

@end
