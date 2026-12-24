#!/bin/bash
# Builds the apps without changing them, then drives them with a small UI test.
set -uo pipefail
OUT="$RUNNER_TEMP/out"; BUILD="$RUNNER_TEMP/build"
mkdir -p "$OUT/iphone" "$OUT/ipad" "$BUILD"
echo "commit $GITHUB_SHA" > "$OUT/summary.txt"
xcodebuild -version | tr '\n' ' ' >> "$OUT/summary.txt"; echo >> "$OUT/summary.txt"

pick() { # newest available simulator whose name starts with $1
  xcrun simctl list devices available -j | python3 -c '
import json, re, sys
best = None
for runtime, devices in json.load(sys.stdin)["devices"].items():
    m = re.search(r"iOS-(\d+)-(\d+)", runtime)
    for d in devices:
        if m and d["name"].startswith(sys.argv[1]):
            key = (int(m[1]), int(m[2]))
            if best is None or key > best[0]:
                best = (key, d["udid"], d["name"])
print(best[1]) if best else sys.exit(1)
print(best[2], "iOS %d.%d" % best[0], file=sys.stderr)' "$1" 2>> "$OUT/summary.txt"
}
IPHONE=$(pick "iPhone 16 Pro") && IPAD=$(pick "iPad Pro 13") || { echo "no simulator" >> "$OUT/summary.txt"; exit 1; }
for d in "$IPHONE" "$IPAD"; do xcrun simctl boot "$d" & done; wait

build() { # folder project target
  if xcodebuild -project "$1/$2.xcodeproj" -target "$2" -sdk iphonesimulator -configuration Debug \
      ONLY_ACTIVE_ARCH=NO ARCHS=arm64 CODE_SIGNING_ALLOWED=NO SYMROOT="$BUILD/$1" OBJROOT="$BUILD/$1-obj" build > "$OUT/build-$1.log" 2>&1
  then echo "built $1" >> "$OUT/summary.txt"; rm "$OUT/build-$1.log"
  else echo "BUILD FAILED $1" >> "$OUT/summary.txt"; fi
}
build Apple_pie Apple_pie; build BMI_calculator BMI_calculator; build Calculator Calculator_2
build Login Login; build Segues Segues; build Temp_convertor Temp_convertor

for d in "$IPHONE" "$IPAD"; do
  xcrun simctl bootstatus "$d" -b > /dev/null
  xcrun simctl status_bar "$d" override --time 9:41 --batteryState charged --batteryLevel 100 --wifiBars 3 || true
  for app in "$BUILD"/*/Debug-iphonesimulator/*.app; do
    xcrun simctl install "$d" "$app" || echo "INSTALL FAILED $app" >> "$OUT/summary.txt"
  done
done

cd .github/screenshots
brew install xcodegen > /dev/null 2>&1; xcodegen generate > /dev/null || { echo "xcodegen failed" >> "$OUT/summary.txt"; exit 1; }
run() { # name udid extra-args
  local name="$1" udid="$2"; shift 2
  TEST_RUNNER_OUT="$OUT/$name" xcodebuild test -project Shots.xcodeproj -scheme Shots -destination "id=$udid" \
    -derivedDataPath "$BUILD/shots" -parallel-testing-enabled NO CODE_SIGNING_ALLOWED=NO "$@" > "$OUT/test-$name.log" 2>&1
  grep -E "^Test Case.*(passed|failed)|error:" "$OUT/test-$name.log" | sort -u >> "$OUT/summary.txt"
}
run iphone "$IPHONE"
run ipad "$IPAD" -only-testing:Shots/Shots/testApplePie
find "$OUT" -name '*.png' | sed "s|$OUT/||" | sort >> "$OUT/summary.txt"
exit 0
