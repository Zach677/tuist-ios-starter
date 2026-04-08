import ProjectDescription

let appName = "__PROJECT_NAME__"
let domainName = "\(appName)Domain"
let testTargetName = "__TEST_SCHEME__"
let bundleId = "__BUNDLE_ID__"

let appScheme = Scheme.scheme(
    name: appName,
    buildAction: .buildAction(targets: [appName]),
    testAction: .targets(
        [.testableTarget(target: testTargetName)],
        expandVariableFromTarget: appName
    ),
    runAction: .runAction(executable: appName),
    archiveAction: .archiveAction(configuration: .release),
    profileAction: .profileAction(executable: appName),
    analyzeAction: .analyzeAction(configuration: .debug)
)

let domainScheme = Scheme.scheme(
    name: domainName,
    buildAction: .buildAction(targets: [domainName]),
    analyzeAction: .analyzeAction(configuration: .debug)
)

let project = Project(
    name: appName,
    options: .options(
        automaticSchemesOptions: .disabled
    ),
    targets: [
        .target(
            name: appName,
            destinations: .iOS,
            product: .app,
            bundleId: bundleId,
            deploymentTargets: .iOS("26.0"),
            infoPlist: .extendingDefault(
                with: [
                    "UILaunchScreen": [
                        "UIColorName": "",
                        "UIImageName": "",
                    ],
                ]
            ),
            buildableFolders: [
                "App/Sources",
                "App/Resources",
            ],
            dependencies: [
                .target(name: domainName),
            ]
        ),
        .target(
            name: domainName,
            destinations: .iOS,
            product: .framework,
            bundleId: "\(bundleId).domain",
            deploymentTargets: .iOS("26.0"),
            infoPlist: .default,
            buildableFolders: [
                "Domain/Sources",
            ],
            dependencies: []
        ),
        .target(
            name: testTargetName,
            destinations: .iOS,
            product: .unitTests,
            bundleId: "\(bundleId).tests",
            deploymentTargets: .iOS("26.0"),
            infoPlist: .default,
            buildableFolders: [
                "App/Tests",
                "Domain/Tests",
            ],
            dependencies: [
                .target(name: appName),
                .target(name: domainName),
            ]
        ),
    ],
    schemes: [
        appScheme,
        domainScheme,
    ]
)
