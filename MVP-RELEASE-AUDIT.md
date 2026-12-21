# FitTrack MVP and release audit

Audit date: 9 October 2026. Scope: the current React/TypeScript app, its active screens, local data flow, bundled camera assets, image quality, dependency advisories, and comparison with the features requested by the owner.

## Deployment verdict

**Public or paid launch: NO-GO.** The build can be hosted as a static HTTPS website, but successful compilation is not evidence that all cameras, browsers, and user journeys work reliably. **Controlled beta: conditional**, with explicit browser-local storage and experimental push-up tracking, after the acceptance checks below. No deployment was performed during this audit.

This is a fitness journal and learning prototype with a local computer-vision coach. It is not yet an AI personal trainer, food scanner, native Android app, or smartwatch application. Do not advertise those capabilities as implemented.

## Product and data flow

React 18 + TypeScript + Vite 6; Tailwind, Framer Motion, Recharts, and MediaPipe Tasks Vision. Eleven navigation sections. Components write browser localStorage; they do not call an application backend. No accounts, authentication, database synchronization, subscriptions, or production monitoring are implemented. Installed Supabase packages alone do not constitute integration.

The camera requests video only after a button press, runs local pose inference, renders tracked landmarks, and checks straight-leg push-up cycles separately. The bundled pose model and WASM avoid a remote inference service. Session rep totals can be saved to workout history. Video is not recorded or uploaded by this app. Browser permission and webcam-driver failures occur before exercise inference.

## Feature comparison

| Requested feature | Current implementation | MVP decision |
|---|---|---|
| Live body tracking and form feedback | Joint overlay, camera selection, visibility checks, push-up counter, preparation countdown; local inference | Experimental beta feature. Complete real-device acceptance testing before promoting accuracy. |
| AI coach and chat | Sample trainer profiles and local message drafts only | Not implemented. Requires a secure server-side provider integration, appropriate scope, error handling, cost limits, and clear privacy controls. Never put provider secrets in frontend code. |
| Dynamic workout planning | Editable scheduled routines, muscle filters, a starter schedule, two fixed plans | Manual planner works. Goal/experience/equipment-based generation is missing. Start with transparent rule-based templates before AI generation. |
| Large video library | 42 catalog entries / 41 unique exercise names, six text-guided sessions, equipment and attachment guides | Curated MVP library. No in-app instructional videos; do not claim 3,000 exercises. |
| Smart gym logging | Session logs with aggregate exercise sets/reps/weight; calendar and lifted volume | Partial. Individual performed sets, RPE, PR detection, workout correction/deletion and progressive-overload recommendations remain to build. |
| Wear OS | Manual steps/water/sleep entries | Not implemented. Needs a native watch app and a synchronization service. |
| AI food scanner | None | Defer. Photo-based nutrition estimates need portion confirmation and editable results; do not promise exact calorie calculation. |
| Nutrition planning | Manual meal macros/fibre, user-selected targets, illustrative meal estimates | Journal is usable; food database and personalized meal planning are missing. |
| Measurements and progress | Measurement add/edit/delete, BMI and trend charts | Usable prototype. Optional missing values and progress wording need additional edge-case review. |
| Accounts and backups | Browser-local records; backup JSON download added in this audit | No sync. In-app restore is still missing; backup download is not equivalent to disaster-recovery testing. |

The official listing at https://play.google.com/store/apps/details?id=homeworkout.fitness.app confirms planning, gym logs, 3,000+ exercises with video, and Wear OS. It also describes AI chat/RPE features. It does not establish that the Pinterest ad, the com.mathan.fitai.app package on Uptodown, and the homeworkout.fitness.app package are all the same product. ChatGPT provider identity and the stated food-scanner/diet capabilities were not independently confirmed from that listing. Treat those as desired features, not verified competitor facts.

## Changes completed in this audit

- Removed the tiny muscle-poster character crops from exercise cards, including dumbbell chest fly. The original crops were roughly 90 x 28–46 pixels and could not produce a sharp enlarged instructional image. Larger chest illustrations, equipment images, anatomy selection and all exercise text remain. Existing source assets are retained for reference, not deleted.
- Made positioning cues visible directly on the exercise cards instead of hiding all guidance behind expansion controls.
- Added a private local JSON backup download in Profile & goals. It exports journal, preferences, workouts, measurements, daily stats and goals, excluding camera device identifiers. It does not upload data and cannot yet restore the backup in-app.
- Split camera, library, history, measurements and progress into on-demand screens. Before the change, the main bundle was about 966 KB; the first audited split build reduced the main bundle to about 307 KB, with camera and chart chunks loaded separately. These are build sizes, not measured page-speed scores.
- Added an application error boundary and an accessible loading message.
- Removed unused react-router-dom and uuid packages flagged by advisories. Applied a compatible source-map-js patch. The subsequent registry audit reported zero known vulnerabilities; this is not a penetration test or guarantee of security.
- Removed the React 18 fetchPriority warning from image elements.

## Recommended MVP

**Positioning:** a focused fitness journal with a guided exercise library and experimental on-device push-up tracking.

Ship these core flows: choose a routine; read equipment/setup/form cues; log actual training; review progress; log meals and daily habits; edit goals; download a local backup. Include the camera as explicitly experimental until it passes the matrix below. Keep sample coaches clearly marked, or exclude them from release navigation. Avoid unrelated facial/height marketing in the primary MVP journey.

A coherent first public version needs a small reliable library with approved clear demonstrations, rather than thousands of uncertain images. Add RPE and individual set logging next, then equipment/goal-based planning. Add server-backed AI chat and meal planning only after that foundation is validated. Food scanning and Wear OS belong to later releases.

## Release blockers and next steps

1. **Camera/device reliability:** internal ASUS starts were observed in earlier turns; external Logitech C920 startup failed. The latest overlay shape changes have synthetic coverage but no completed real-camera accuracy assessment. Test permission grant/deny, start/stop/restart, device switch, two views, tracking loss, and full rep cycles in Chrome/Edge desktop and real Android/iOS browsers. A phone-shaped desktop preview is not a real phone-camera test.
2. **Complete data recovery:** add a validated import/restore flow, exercise edit/delete, and clear storage notices. Verify export/restore on a fresh browser before promising backups. Hosting creates a new origin, so localhost records do not automatically move to the hosted app.
3. **Instructional assets:** retain only clear, accurate, rights-approved images/videos. Pinterest uploads and AI-restored source crops do not establish commercial usage permission or anatomical accuracy. The remaining media require a provenance/permission review before sale.
4. **Public product scope:** release copy must state local storage, camera estimates, and implemented exercise support. No claims of AI chat, all-exercise form correction, food scanning, automatic calorie burn, or watch sync.
5. **Hosting acceptance:** use HTTPS; serve bundled /pose model and WASM correctly; verify MIME types and camera permission in the hosted browser. Configure hosting/security headers appropriate to camera and static assets. No hosting provider/account was selected here.
6. **Operational readiness:** define support/contact, a plain-language data-handling notice, and an error reporting approach that does not collect raw camera frames by default. Check keyboard dialogs, contrast, small-screen layout and empty states on the final build.
7. **Progress edge cases:** current body-fat improvement cards compare first/last measurements even when a percentage was not supplied; review missing values before public launch. Charts labeled recent activity use the latest seven sessions, not a seven-day aggregation. Body measurement/history charts use kg regardless of the studio's lb preference. Workout modal needs stronger keyboard/label review.

## Evidence and limits

- Static inspection covered all active screen components and storage, journal, fitness, pose overlay, push-up and camera utilities. Dashboard.tsx is unused legacy code; the active dashboard is Today in JournalPages.tsx.
- Seven existing scripts passed: storage, journal, fitness preferences/volume, camera retry/lock behavior, push-up cycles, overlay geometry/smoothing, and image-window coverage. The image-window test checks source coverage; it does not assert that removed low-quality images are still rendered.
- Final type checking and production build passed after the dependency and error-boundary changes. The final main chunk is 307.69 KB (100.20 KB gzip); the largest deferred chart chunk is 388.79 KB.
- Browser smoke observations confirmed Today, studio, sample coaches, plans, nutrition, profile and measurement rendering. Some navigation actions on hidden desktop sidebar controls did not establish a successful history/progress transition. The browser tab then became unavailable to automation. Therefore a complete end-to-end browser pass, backup-download validation and final screenshot proof were not completed. No user journal was modified for test data.
- Production dependency advisories were checked against the package registry. The initial sandbox network request failed; the authorized host request succeeded. After removing the unused vulnerable packages and patching the build dependency, npm reported zero known vulnerabilities.

**Acceptance rule:** do not turn this verdict into GO because a build succeeds. Public release requires the device matrix, data recovery, media review and core flow verification above. The current deliverable is the improved prototype plus this release plan.


## Follow-up: workout records and restore

Added optional individual performed sets with reps, kg and RPE (1–10), workout edit/delete, exact performed-set volume, and local backup restore with validation, replacement preview and rollback on storage failure. Old aggregate logs remain readable. Restore refreshes the app after applying data. Backup validation/rollback and set-volume tests passed alongside existing storage/preferences checks, type checking and the production build. Live browser acceptance of these new screens remains outstanding because no preview tab was available. Camera recovery was reported by the owner; subsequent curved overlay changes passed synthetic checks but do not establish rep-count accuracy across devices. The public-release verdict remains NO-GO pending the other acceptance checks.

## Follow-up: training tools

Workout studio now includes a pause/resume/reset rest timer, heaviest logged external-weight sets (no estimated 1RM), and a reviewed-before-save template planner for 2–4 days, beginner/intermediate experience, bodyweight/dumbbell/gym equipment and general/strength/muscle goals. Templates append to existing routines and start resistance at zero. Plank guidance uses timed holds. All 54 option combinations and legacy/individual-set record handling passed automated checks. Timer uses an absolute deadline to avoid accumulating interval drift; leaving the studio stops it. Browser/mobile acceptance is still required.

## Browser follow-up

Observed timer countdown and pause/resume controls, equipment selection and correct dumbbell plan preview, and three editable performed-set rows without saving test data. Fixed accessible workout field names, dialog semantics, focus entry, Escape closing and Tab containment. Verified labeled dialog and Escape closing in browser (close animation completes asynchronously). Type checking and build passed. Saved training-tools-verified.png. Real phone testing, persistent workout edit/delete and backup file restoration in browser remain outstanding.

## Persistence and responsive acceptance

Isolated localhost:3011 test records were used, leaving localhost:3010 data untouched. Verified creation with individual set weights, persistence after reload, editing without duplication, personal-record update to 25 kg × 8 reps, backup file download, validated file chooser import, replacement restore followed by the same edited workout, and deletion to empty history. Fixed undefined reps in draft summaries for performed-set exercises. Tested studio/planner at 390×844; document content did not exceed viewport width (385px reported). Saved mobile-release-check.png. This is responsive desktop emulation, not physical phone-camera acceptance. Account/sync/payment, commercial media approval and hosted HTTPS device tests still block a paid public launch.

9 October: Dedicated Supabase license backend deployed and tested; account and activation gate implemented; local journal isolation tested. Real email activation and owner management remain unverified. Public paid release remains pending.

Owner controls implemented and deployed: protected issuance, listing, revocation, private owner membership and audit. Authenticated-role database tests passed. Owner-browser interaction remains to verify. Password recovery, mail delivery and HTTPS family deployment remain next.
