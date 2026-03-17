# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Build & Run

Open `GoldTracker.xcodeproj` in Xcode. Select a simulator or device, then press ⌘R. There is no CLI build system — all building is done through Xcode.

Minimum deployment target: **iOS 26.2** (Xcode 26+). Swift Charts requires iOS 16+.

## Architecture

MVVM with a unidirectional data flow: `Service → ViewModel → Views`.

- **`Services/GoldPriceService.swift`** — Pure networking layer. Two `async throws` functions fetch live price (`api.gold-api.com/price/XAU`) and 30-day history (`freegoldapi.com/data/latest.json`). No state.
- **`ViewModels/GoldPriceViewModel.swift`** — Single `@MainActor ObservableObject`. Owns all published state. Fires both API calls concurrently via `async let`. Auto-refreshes every 60 s via a Combine timer. Price change is computed relative to the oldest point in the 30-record history window.
- **`Views/`** — `ContentView` is the root; `PriceHeaderView` and `PriceChartView` each take `@ObservedObject var viewModel: GoldPriceViewModel`.
- **`Models/`** — Plain `Codable` structs. `GoldPricePoint.parsedDate` parses `"yyyy-MM-dd"` strings for chart x-axis.

## Key Project Settings

`SWIFT_DEFAULT_ACTOR_ISOLATION = MainActor` is enabled — all types are implicitly `@MainActor` unless explicitly annotated otherwise.

`ENABLE_APP_SANDBOX = YES` with no entitlements file. Network requests work on iOS/simulator. For macOS builds, add `com.apple.security.network.client = true` in an `.entitlements` file.

## File Layout Note

Source files live at the **project root** (`App/`, `Models/`, `Services/`, `ViewModels/`, `Views/`), not inside the `GoldTracker/` subfolder. The `GoldTracker/` subfolder only contains `Assets.xcassets` and is managed as a `PBXFileSystemSynchronizedRootGroup`. New Swift files added at the root must be manually added to the Xcode target.
