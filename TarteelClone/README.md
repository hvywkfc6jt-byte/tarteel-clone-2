# Tilovat — iOS SwiftUI prototype

A native iPhone prototype inspired by Quran reading and memorization apps. It includes a home dashboard, searchable surah list, memorization practice screen, and progress view. Interface copy is in Uzbek.

## Open in Xcode

Open `TarteelClone.xcodeproj` in Xcode and run the `TarteelClone` scheme on an iOS simulator or device. Set your Apple development team in Signing & Capabilities if you want to install it on a device.

## Cloud IPA build

The repository root includes `codemagic.yaml`. Connect this repository to Codemagic, add an App Store Connect integration named `codemagic`, and configure Apple signing for bundle ID `uz.tilovat.quran`. The `ios-ipa` workflow archives the app and exposes the signed IPA as a build artifact.

## Current scope

The recitation button currently changes the practice UI state; it does not record audio or recognize recitation. The Quran list is a small sample, and the detail sheet intentionally avoids presenting incomplete Quran text as complete. Connect a verified Quran text source and a recitation recognition service before shipping. Progress figures are sample UI data.
