// swift-tools-version:5.9
import PackageDescription

let package = Package(
  name: "DesktopDaemons",
  platforms: [.macOS(.v14)],
  products: [
    .executable(name: "WorkspaceWindowSwitcherDaemon", targets: ["WorkspaceWindowSwitcherDaemon"]),
  ],
  targets: [
    .target(name: "DesktopCommandSockets", path: "command-sockets"),
    .executableTarget(
      name: "WorkspaceWindowSwitcherDaemon",
      dependencies: ["DesktopCommandSockets"],
      path: "swift-sources",
      exclude: ["__tests__"]
    ),
  ]
)
