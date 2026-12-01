# Yandex Mobile Ads KMP SDK

Kotlin Multiplatform plugin for the Yandex Ads SDK. Allows KMP developers to integrate Yandex ads into Android and iOS apps using Compose Multiplatform.

## Documentation

Documentation is available on the [official website][DOCUMENTATION].

## License

EULA is available at the [EULA website][LICENSE].

## Integration

### 1. Add the Gradle dependency

Starting with version 8.7.0, the KMP plugin and the Android Yandex Mobile Ads SDK are
published to the Yandex Mobile Ads Maven repository. Add it in your `settings.gradle.kts`:

```kotlin
dependencyResolutionManagement {
    repositories {
        google()
        mavenCentral()
        maven {
            url = uri("https://ads.maven.yandex.net/")
            content {
                includeGroup("com.yandex.android")
                includeGroupAndSubgroups("com.yandex.ads")
            }
        }
    }
}
```

In your shared module's `build.gradle.kts`:

```kotlin
commonMain.dependencies {
    implementation("com.yandex.ads.multiplatform:mobileads-compose:<version>")
}
```

### 2. Configure iOS dependencies

Choose CocoaPods or Swift Package Manager to add the native iOS SDK. In either
case, use the native SDK version required by the KMP library.

Existing CocoaPods integrations remain supported when updating the KMP library;
switching to SPM is optional.

#### CocoaPods

Add `YandexMobileAds` to your app's `iosApp/Podfile` (replace `iosApp` with your
Xcode app target name):

```ruby
source 'https://cdn.cocoapods.org/'

platform :ios, '15.0'

target 'iosApp' do
  use_frameworks!
  pod 'YandexMobileAds', '<version>'
end
```

Install the pods and open the app's `.xcworkspace` in Xcode:

```shell
cd iosApp
pod install --repo-update
open iosApp.xcworkspace
```

#### Swift Package Manager

In Xcode, use **File > Add Package Dependencies**:

| Package URL | Product to add to your iOS app target |
| --- | --- |
| `https://github.com/yandexmobile/yandex-ads-sdk-ios` | `YandexMobileAds` |
| `https://github.com/yandexmobile/yandex-ads-sdk-mediation-ios` (optional) | `YandexMobileAdsMediation` for all available adapters |

Use versions compatible with the KMP library. For individual adapters, select
products in your local `Package.swift` target instead of `YandexMobileAdsMediation`:

```swift
.product(name: "GoogleYandexMobileAdsAdapters", package: "yandex-ads-sdk-mediation-ios"),
.product(name: "AppLovinYandexMobileAdsAdapters", package: "yandex-ads-sdk-mediation-ios"),
```

See the sample's [Package.swift](iosApp/AdsDependencies/Package.swift) for a complete
local package. Link its library product to your iOS app target.

Keep the Kotlin framework static (`isStatic = true`).

Add `$(inherited) -ObjC` to **Other Linker Flags**. When migrating from CocoaPods,
remove overlapping SDK and adapter pods, including AppMetrica.

### 3. Initialize the SDK

Call `YandexAds.initialize()` before loading any ads:

```kotlin
import com.yandex.mobile.ads.kmp.YandexAds

@Composable
fun App() {
    LaunchedEffect(Unit) {
        YandexAds.initialize()
    }
    // ...
}
```

## Usage

### Banner Ad

```kotlin
import com.yandex.mobile.ads.kmp.banner.Banner
import com.yandex.mobile.ads.kmp.banner.BannerAdSize
import com.yandex.mobile.ads.kmp.banner.BannerEvents
import com.yandex.mobile.ads.kmp.common.AdRequest

Banner(
    adRequest = AdRequest(adUnitId = "your-ad-unit-id"),
    adSize = BannerAdSize.Inline(width = 320, maxHeight = 50),
    modifier = Modifier.fillMaxWidth(),
    events = BannerEvents(
        onAdLoaded = { /* ad loaded */ },
        onAdFailedToLoad = { error -> /* handle error */ },
        onAdClicked = { /* ad clicked */ },
        onImpression = { data -> /* impression tracked */ },
    ),
)
```

### Interstitial Ad

```kotlin
import com.yandex.mobile.ads.kmp.compose.rememberInterstitialAdLoader
import com.yandex.mobile.ads.kmp.common.AdRequest

val loader = rememberInterstitialAdLoader()
val scope = rememberCoroutineScope()

// Load
scope.launch {
    try {
        val ad = loader.loadAd(AdRequest(adUnitId = "your-ad-unit-id"))
        // Show when ready
        ad.show()
    } catch (e: Exception) {
        // handle error
    }
}
```

### Rewarded Ad

```kotlin
import com.yandex.mobile.ads.kmp.compose.rememberRewardedAdLoader
import com.yandex.mobile.ads.kmp.common.AdRequest

val loader = rememberRewardedAdLoader()
val scope = rememberCoroutineScope()

// Load
scope.launch {
    try {
        val ad = loader.loadAd(AdRequest(adUnitId = "your-ad-unit-id"))
        // Show when ready
        ad.show()
    } catch (e: Exception) {
        // handle error
    }
}
```

### App Open Ad

```kotlin
import com.yandex.mobile.ads.kmp.compose.rememberAppOpenAdLoader
import com.yandex.mobile.ads.kmp.common.AdRequest

val loader = rememberAppOpenAdLoader()
val scope = rememberCoroutineScope()

// Load
scope.launch {
    try {
        val ad = loader.loadAd(AdRequest(adUnitId = "your-ad-unit-id"))
        // Show when ready
        ad.show()
    } catch (e: Exception) {
        // handle error
    }
}
```

## Policies

Configure user consent before loading ads:

```kotlin
// GDPR user consent
YandexAds.setUserConsent(true)

// Location tracking
YandexAds.setLocationTracking(true)

// COPPA age restriction
YandexAds.setAgeRestricted(false)
```

## Sample app

This project is a working sample demonstrating all ad formats. To run it:

**Android:**
```shell
./gradlew composeApp:assembleDebug
```

**iOS:**
```shell
open iosApp/iosApp.xcodeproj
```

Xcode resolves the SDK and mediation packages automatically. Then build and run (⌘R).
BigoADS and zMaticoo are not included in the iOS sample until their SPM packages are available.

The iOS sample uses Google’s test `GADApplicationIdentifier` in `Info.plist`.
Replace it with your own AdMob app ID for your application.

[DOCUMENTATION]: https://yandex.com/dev/mobile-ads/doc/intro/about.html
[LICENSE]: https://yandex.com/legal/mobileads_sdk_agreement/
