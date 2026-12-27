# Sunset Rush | Windows setup

This is source code. The cloud Mac generates an Xcode project from project.yml. The browser edition and this release share the same game code. Progress stays on each device.

Choose Buddy Duel for two turns on one device. Finish the first run and pass the phone. The second player races a ghost. Check both times, rematch and exit to grid. Solo mode awards medals and a one-time 200 credit bonus for completing the Cup. Run node test.cjs to simulate both modes.

For a paid download, select a price in App Store Connect after the account holder accepts the Paid Apps Agreement and supplies tax and banking details. No in-app payments or advertising are configured. Replace both support email placeholders in Store-copy.md before hosting those pages.

## Try it free first

1. Extract the ZIP in Windows Explorer. Open App/index.html in Edge or Chrome. Click Start Race, hold W, steer A/D, brake S, hold Space for nitro, release to recharge. P pauses. Garage lets you change course, buy cars with race winnings, and toggle auto gas. Progress depends on local storage. A private window or clearing storage can reset it.
2. Create a private repository at https://github.com/new and use Add file → Upload files. Drag the extracted contents including the entire App folder. Check codemagic.yaml and project.yml are at the repository root. Do not upload the ZIP or any credentials.
3. Connect just this repository at https://codemagic.io/ and select the codemagic.yaml configuration. Check cloud build pricing and available minutes first. Run the simulator workflow to compile without Apple distribution credentials. It checks for a bundled game file. This workflow does not install a game on your phone. If Codemagic asks for a missing integration at import, temporarily remove the release section starting at “  release:” from the online YAML until step 5.
4. Optional local logic checks with Node installed on Windows — open a terminal in the extracted folder and run node test.cjs. The tests simulate input and stub graphics and hardware. They do not test iOS.

## Sign and install on your iPhone

5. Enroll at https://developer.apple.com/programs/enroll/ with your own Apple ID. Review the fee and individual seller name requirements before enrolling. In Certificates, Identifiers & Profiles register an explicit App ID using com.daguilar.sunsetrush82. If unavailable, replace this example in BOTH YAML files and use your new ID everywhere. Create an iOS app in https://appstoreconnect.apple.com/ with that bundle ID, a unique SKU and an available name. Verify rights to the name before launch.
6. In App Store Connect under Users and Access → Integrations, request API access if necessary and create a team API key with App Manager access for the upload. In Codemagic Team settings → Integrations → App Store Connect, configure the key with issuer ID, key ID and private .p8 file. Name the integration SunsetRushKey. Keep the key private. Never put secrets in Git, the game or chat.
7. Under Codemagic team code signing identities, create or upload an Apple Distribution certificate including its private key. Create an App Store Connect distribution provisioning profile in the Apple developer portal for that certificate and the game's App ID. Import the matching profile into Codemagic. See https://docs.codemagic.io/yaml-code-signing/signing-ios/ for setup. Restore the release section if removed. Run release manually only when ready to upload. It builds an IPA and uploads to App Store Connect. It does not submit for review. For existing apps use a build number higher than previous uploads.
8. After processing, answer export compliance questions accurately. Add yourself to an internal TestFlight group with the build, install Apple's TestFlight on the iPhone, then install from the invitation. Try both landscape orientations, simultaneous steering and gas, sound toggle, haptics, pause during interruption, offline launch in airplane mode, purchases with earned credits, persistence after relaunch, and a full race on each track. Check smaller phone layouts. Take real landscape screenshots of the start, gameplay and garage. Check Apple screenshot requirements for current sizes.

## Submit only after device testing

Use Store-copy.md as a draft. Supply working public support and privacy URLs, review the privacy answers, complete the age rating, set pricing/availability, add contact details, upload screenshots, select the tested build, and submit for Apple review yourself. Check https://developer.apple.com/app-store/review/guidelines/ including 4.2. This is a bundled WebKit game with native feedback and lifecycle handling. Apple decides whether the experience qualifies.

No release was signed, compiled or submitted when this package was prepared. Keep the source private until you have reviewed the game. If adding ads, analytics, accounts or paid items later, revisit the privacy policy and store disclosures.
