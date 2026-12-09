// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "AdstirSDKMediationAdapterUnityAds",
    platforms: [.iOS(.v13)],
    products: [
        .library(
            name: "AdstirAdsMediationAdapterUnityAds",
            targets: ["AdstirAdsMediationAdapterUnityAdsTarget"]),
    ],
    dependencies: [
        .package(
            url: "https://github.com/united-adstir/adstirsdk-swift-package.git",
            exact: "2.17.10"
        ),
        .package(
            url: "https://github.com/Unity-Technologies/Unity-Ads-Swift-Package.git",
            exact: "4.17.0"
        ),
    ],
    targets: [
        .target(
            name: "AdstirAdsMediationAdapterUnityAdsTarget",
            dependencies: [
                .target(name: "UnityAdsAdapter"),
                .product(name: "UnityAds", package: "Unity-Ads-Swift-Package"),
                .product(name: "AdstirAds", package: "adstirsdk-swift-package"),
            ],
            path: "Sources/AdstirSDKMediationAdapterUnityAds-Swift-Package"
        ),
        .binaryTarget(
            name: "UnityAdsAdapter",
            url: "https://dl.ad-stir.com/sdk/spm/2.17.10/AdstirAdsMediationAdapterUnityAds.xcframework.zip",
            checksum: "08fdfdb548b91869ac4b9f1472d3c8838206347ddff4c2c353dab3f056dd2277"
        ),
    ]
)
