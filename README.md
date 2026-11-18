# Socure Device Risk SDK React Native Bridge

The Socure Device Risk SDK React Native bridge provides Reach developers with the ability to call the Socure Device Risk SDK, either the [Android](https://github.com/socure-inc/socure-sigmadevice-sdk-android) or [iOS](https://github.com/socure-inc/socure-sigmadevice-sdk-ios) native library variants, through React.

## Latest Release

[![GitHub release](https://img.shields.io/github/v/release/socure-inc/socure-sigmadevice-demo-app-react-native)](https://github.com/socure-inc/socure-sigmadevice-demo-app-react-native/releases/latest)


## Run the sample app
### Prerequisites
Make sure you have following components installed
* Xcode
* Android Studio
* React Native

### Install dependencies

```
yarn install
```

`yarn install` also applies the patches in `patches/` via `patch-package`. The `react-native-screens` patch adds the Swift Package Manager manifest that the library does not ship upstream.

#### Regenerating the `react-native-screens` patch

The patch is tied to the installed `react-native-screens` version and must be regenerated whenever that dependency is upgraded:

1. Delete `node_modules/react-native-screens/Package.swift`, then run `npx react-native spm scaffold` to generate a new manifest from the podspec.
2. In the generated `Package.swift`, add `.headerSearchPath("common/cpp/react/renderer/components")` to both `cSettings` and `cxxSettings`. The scaffolder does not translate the podspec's `header_dir = "rnscreens"`, so `<rnscreens/...>` includes fail to resolve without it.
3. Run `yarn patch:screens` and commit the updated file in `patches/`.

Always use `yarn patch:screens` rather than calling `patch-package` directly. Its `--exclude` filter keeps Xcode (`.swiftpm`), Gradle (`android/build`, `android/.cxx`) and Finder (`.DS_Store`) output out of the patch.

Once `react-native-screens` ships its own `Package.swift`, delete the patch and remove `patch-package`.

### SDK key
Update the `sdkKey` value in the `SDKConfig` object in `config.ts`.

### Platform
#### iOS

The iOS project uses Swift Package Manager (no CocoaPods). Generate the SPM packages, then build and run:

```
npx react-native spm
react-native run-ios
```

To build from Xcode, open `ios/DeviceRiskReactDemoApp.xcodeproj` (there is no `.xcworkspace`). Re-run `npx react-native spm` after adding or upgrading native dependencies.

#### Android
```
export JAVA_HOME=/Library/Java/JavaVirtualMachines/jdk-17.jdk/Contents/Home
react-native run-android
```

**Note:** This project requires Java 17 for Android builds. Make sure to set the JAVA_HOME environment variable accordingly.

## Configuration and usage
For instructions on how to configure the SDK, see the [React Native documentation](https://developer.socure.com/docs/sdks/digital-intelligence/react-native-wrapper) on DevHub.
