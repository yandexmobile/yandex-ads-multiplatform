// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "AdsDependencies",
    platforms: [.iOS("15.0")],
    products: [.library(name: "AdsDependencies", targets: ["AdsDependencies"])],
    dependencies: [
        .package(url: "https://github.com/yandexmobile/yandex-ads-sdk-ios", exact: "8.7.0"),
        .package(url: "https://github.com/yandexmobile/yandex-ads-sdk-mediation-ios", exact: "8.7.0"),
    ],
    targets: [
        .target(
            name: "AdsDependencies",
            dependencies: [
                .product(name: "YandexMobileAds", package: "yandex-ads-sdk-ios"),
                .product(name: "YandexMobileAdsMediation", package: "yandex-ads-sdk-mediation-ios"),
                .product(name: "YandexMobileAdsAdMobAdapters", package: "yandex-ads-sdk-mediation-ios"),
            ]
        ),
    ]
)
