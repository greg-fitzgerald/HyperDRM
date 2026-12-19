# HyperDRM 0.16.0

- Choose PicCap for individual HDMI inputs in Auto mode. The HDMI rules are off by default. Existing Auto PicCap and manual PicCap timing are preserved. [PR #11](https://github.com/matze19999/HyperDRM/pull/11)
- Choose optional color modes and scene-cut smoothing in the TV app or through Home Assistant. The TV app shows Home Assistant changes on its next status refresh. Original is the default color mode. [PR #13](https://github.com/matze19999/HyperDRM/pull/13)
- Fix raw RGB output for measured LED profiles on Hyperion. The fix passed the regression tests. Retesting on the reported LG B3 is pending. [Issue #12](https://github.com/matze19999/HyperDRM/issues/12)
- Add an optional rectangle profile for the LG OLED65G69LS.DEUQLJP and document community compatibility results for the C2, C5, C6 and G6. [G6 test report](https://github.com/matze19999/HyperDRM/pull/8) · [G6 profile](https://github.com/matze19999/HyperDRM/pull/9) · [Compatibility](https://github.com/matze19999/HyperDRM#compatibility)
- HyperDRM is now MIT-licensed. The IPK includes the license and third-party notices.

## Thanks

Thank you to @FabianWeyerstall for the HDMI rules, color modes and C5 testing, and to @bruvv for the G6 profile, HDMI fallback tests and compatibility report. Thanks to @lamiska for diagnosing the Hyperion issue, @venku122 and @luisgcoss for the C2 and C6 compatibility reports, and @niklasrah for sharing the B4 calibration results. Thanks to everyone who contributed code, reports and testing to this release.
