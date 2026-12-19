# HyperDRM for LG CX

This fork of [HyperDRM 0.16.0](https://github.com/matze19999/HyperDRM/tree/v0.16.0) runs on a rooted LG CX with webOS 5.6.2, glibc 2.28 and JSON-C 4. The CX firmware tested here lacks all four LG histogram entry points. Recompiling alone cannot add them.

## What works on the CX

* The app detects missing histogram functions at startup. It displays PicCap controls and a preview of up to 32 raw LED colors from the selected receiver. Each preview swatch comes from the receiver's LED stream. No screen images are stored.
* Start and Stop query PicCap first and send a command only if the requested state differs. Reading status never changes the PicCap destination or starts a stopped capture session.
* PicCap keeps its own capture, power and autostart configuration. The service skips histogram startup, input preview changes, calibration and automatic switching in this mode. You can keep PicCap autostart enabled.
* Protected video can still appear black. This build adds no protected-video capture capability. It also cannot repair a firmware implementation with all four symbols present but a nonfunctional initializer.

## Checking playback on the CX

**Test connection** checks whether the receiver accepts a connection. The LED preview shows the colors the receiver reports. Both can work even when an app's protected video produces no usable colors.

On the tested CX, webOS menus produced changing colors. During protected live playback in the built-in YouTube TV app, all seven LED channels stayed black for 195 consecutive updates. PicCap remained connected to HyperHDR. Increasing LED brightness cannot recover color from an all-zero signal.

The CX build uses PicCap alone for capture. A separate experiment with a legacy picture statistics interface coincided with an abnormal TV restart. Avoid using that interface on the CX. The package contains no such test or driver access.

## Installation

1. Set up PicCap and a working HyperHDR or Hyperion receiver. Enable the JSON TCP server for the LED preview and the FlatBuffer server for PicCap.
2. Install [the CX package](../HyperDRM_0.16.1_arm.ipk) through the normal webOS developer installer. An existing HyperDRM app with the same package ID would be updated. Back up its settings first.
3. Before opening the app, elevate the HyperDRM service through Homebrew Channel.

```sh
luna-send -n 1 luna://org.webosbrew.hbchannel.service/elevateService '{"id":"org.webosbrew.histogramhyperion.service"}'
```

4. Open HyperDRM. The default monitor uses local HyperHDR on JSON port 19444 and FlatBuffer port 19400. If necessary, match Receiver to your PicCap destination. Changing the preview destination leaves PicCap settings untouched. Check **Test connection**, then **Start**.

To remove a fresh installation, uninstall HyperDRM from the webOS launcher. In compatibility mode no HyperDRM capture startup hook is added. PicCap and HyperHDR remain separate installations.

## Build and test

Use Python 3 and Zig 0.13.0 on the build host. From the repository root run

```sh
sh compat/build-cx.sh
sh compat/build-cx.sh test_json_protocol test_layout test_receiver_stream test_service_lifecycle test_handover test_atomic_file
for test in tests/*.test.js; do node "$test" || exit 1; done
python3 -m unittest discover -s tests
```

The script accepts a path to Zig in the ZIG environment variable. The second command builds ARM test programs in the repository root. Run those on the TV in a temporary working directory. The test binaries use simulated receivers and temporary settings. The atomic file suite intentionally simulates a directory sync failure.

The build targets ARM EABI with position-independent code and large file support. A build-specific compatibility file selects the ARM stat ABI for glibc 2.28. The JSON-C 4 parser uses strict mode to reject trailing input. Nonzero archive timestamps let the webOS 5 installer verify the package normally.

The CX passed all six native suites, package installation, app launch, service status, a live FlatBuffer connection test, PicCap stop and restart, and a live LED preview. A cold boot and the physical appearance of the lights were not tested. The upstream documentation describes features available on TVs with the full histogram API.
