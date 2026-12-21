# Resume here — 9 October 2026

The owner explicitly stopped release work because credits are exhausted. Save this handoff and resume remaining work when asked. Do not run image generation or rename the product until the owner supplies the final name. FitTrack is a working name. The final logo, app icon and branding are not done.

## Current location and deployment

- Source: this directory, outputs/fittrack. React 18, TypeScript, Vite, Tailwind, Framer Motion, Recharts and local MediaPipe pose tracking.
- HTTPS family beta: https://fittrack-family-beta.netlify.app
- Netlify site: 64c245b1-1c92-4184-af66-ed56c8a299b7; team bryan2wyatt. CLI login completed. Published deploy: 6ac92404b0b5a0f104433887.
- Dedicated Supabase project: dyipfnatjippdcsbolox, Stavo organization. Other projects must remain untouched.
- Browser uses only the publishable Supabase key. No service key belongs in frontend code.
- Owner account is verified and its first tester license was activated. Private owner membership was enrolled. Do not issue a second owner license unnecessarily.

## What works / what was verified

- Account signup/sign-in, account-bound tester and paid lifetime code activation, logout and periodic access checks.
- Owner controls under Profile & goals: issue codes, show one-time code, list recent licenses and revoke with confirmation. Database checks authorize the verified owner and reject ordinary accounts. Hashed codes and private owner/audit tables are not readable by customers.
- Actual sets/reps/weight/RPE logging, workout edit/delete, volume and PR records, rest timer, planner templates, manual nutrition/habit journal, measurements, progress and validated backup restore.
- Camera selection and lifecycle, local pose overlay with curved limb chains, straight-leg push-up counter and saved totals. This is experimental tracking, not a general AI personal trainer.
- Password reset request and new-password screens implemented; PASSWORD_RECOVERY handling and /reset-password route included. Full email delivery and real reset completion are still unverified.
- Public /privacy, /terms and /support pages are deployed. Terms describe a free adults-only family beta; public paid sales are deferred until final commercial terms.
- Original generated front and back body-map images replace branded source anatomy. Equipment/exercise reference crops were replaced with original schematic illustrations; these are equipment-family illustrations, not exact machine or movement demonstrations. Written explanations remain. This visual tradeoff needs owner review.
- Production asset preparation includes only original anatomy and local pose assets. Uploaded reference posters/restored derivatives are preserved locally but excluded from deployment.
- Typecheck/build passed; production npm audit reported zero known vulnerabilities. Camera fallback/locks/retries, overlays, rep logic, 54 planner combinations, storage/account isolation, journal, fitness and backup checks passed. These are synthetic/code checks, not physical device certification.
- Hosted sign-in and reset-request UI rendered without observed browser errors. HTTPS routes, image/model/WASM assets and security headers returned expected responses.
- Supabase Site URL is https://fittrack-family-beta.netlify.app. Allowed URLs include hosted root and /reset-password plus localhost root and /reset-password. An extra scheme-less entry fittrack-family-beta.netlify.app was added in the owner's tab; review/remove it when appropriate.
- Responsive override did not change the observed test viewport (it stayed 1280px). Do not claim a new mobile viewport test passed this turn. Prior local studio mobile emulation passed; physical phone testing remains required.

## Resume in this order

1. Get final app name; design original logo and app icon, then update visible branding, document titles and icons. Keep existing hosting/backend identifiers stable until a migration is deliberately planned. Owner plans to purchase their own domain later. No domain purchase or subscription pricing is authorized yet.
2. Finish transactional email setup. The connected Resend account has NO verified domains. Pending question: public support email and owned sender domain. Configure verified SMTP in Supabase only after domain verification; keep credentials server-side. Do not disable email verification to sidestep delivery problems. The current default sender is unsuitable for general family/customer signup. Read relevant email/Supabase instructions and verify actual confirmation/reset delivery with owner participation; never enter a new user password for them.
3. Inspect password minimum/security settings. Email verification is currently enabled, anonymous sign-in disabled. Supabase advisor warns leaked-password protection is disabled; official docs say it requires Pro or higher. Do not buy an upgrade without authorization. Private tables have INFO no-RLS-policy findings intentionally because all direct customer access is denied.
4. Verify real hosted owner and customer journeys: existing owner sign-in, code issuance/copy, family activation, customer denial of owner endpoints, logout, revocation and password recovery. Do not revoke the owner's active license as a test. Use disposable test licenses and rollback DB tests.
5. Run physical desktop/internal/external webcam and Android/iOS tests: permission denial, start/stop/restart, device switch, tracking loss, full push-up cycles, false counts and camera cleanup after navigation/logout. No UI automation substitute proves camera accuracy. Have family testers perform and report these steps.
6. Review original anatomy highlight alignment and schematic library visuals with owner. Replace generic schematics with original/licensed per-exercise and per-equipment demonstrations for a premium release; do not reintroduce blurry crops or assume Pinterest rights. AI illustrations are educational and require review. Preserve all useful written instructions.
7. Finalize policy details: operator/support identity, actual provider retention/deletion process, service/hosting disclosures, paid access/refund terms and chosen markets. Current privacy page is an accurate beta disclosure, not a complete jurisdiction-specific commercial privacy policy. Cloud journal sync, automated payments and subscriptions are not implemented.
8. Family test and fix actual reports, then decide public paid launch readiness. Do not label the whole project finished before above checks. Domain, checkout/subscription billing, AI chat/food scanner, instructional videos and smartwatch integration are separate future scope unless explicitly added.

## Data/privacy facts

Workouts, measurements, meals and preferences remain browser-local, separated by account. License access follows the account across devices; fitness records do not. Export from localhost and restore on hosted origin deliberately. Camera frames are processed on-device and are not recorded/uploaded by the app. Supabase stores authentication and license/security records. Hosting/auth providers receive normal network information; decorative Unsplash requests contact its image service. No intentional advertising/analytics tracker was added. Downloads contain private fitness data. Owner dashboard exposes status/account identifiers/private notes, not passwords or code hashes.

## Important files and validation

- src/components/LicenseAccess.tsx, PasswordRecovery.tsx, OwnerDashboard.tsx, ReleaseInfo.tsx
- src/components/MuscleMap.tsx, LearningIllustration.tsx, DetailImage.tsx
- src/utils/accountStorage.ts, licenseClient.ts, camera.ts, poseOverlay.ts, pushups.ts
- license-setup.sql and owner-dashboard-setup.sql are saved applied setup SQL, not fresh migrations to blindly re-run.
- netlify.toml and scripts/prepare-public.mjs control the release. .netlify is ignored. Source public/reference assets are not deploy assets.
- LICENSE-ACCESS-PLAN.md and MVP-RELEASE-AUDIT.md contain historical notes; this handoff supersedes stale status paragraphs.
- Root workspace work/check-camera.mjs, check-overlay.mjs, check-pushups.mjs, check-training.mjs, check-account-storage.mjs.
- Storage/journal/fitness/backup scripts need: node --import ./work/test-account-loader.mjs work/check-<name>.mjs from workspace root.
- Rebuild before redeploying changes. No additional deployment happened after removing unused legacy body-map arrays; rendered paths were unchanged, but rebuild normally on resume.

## Open questions / next user participation

Final product name; public support email; owned sender domain; whether paid access stays lifetime or moves to subscription later; physical device reports. Do not repeat questions already answered: separate Supabase project under Stavo, lifetime paid codes, sample coaches, free family testers. Avoid another generic planning loop: read this file and do the next unfinished task.

## Resumed 10 October 2026
Owner chose final name RIGHTTRACK. No owned email sender domain/support email yet. Visible app branding/title/error messages renamed; original vector logo and icon in public/brand, displayed in sidebar and access gate, favicon added. Internal storage keys, backup format, license RPC names and FT codes deliberately retained for compatibility. Typecheck and production build passed. Branding deployment is being published; verify live result before calling this complete. SMTP delivery and physical device acceptance remain blockers.
RIGHTTRACK branding published and verified live: deploy 6ac982d47b0111a3e620f923. Live title and access-gate logo confirmed in browser. Proof: righttrack-live.png. No SMTP/domain changes made.

## Testing release, 10 October 2026
Read TESTING-RELEASE.md first. Final name is RIGHTTRACK; branding was completed. /test is an intentional free public testing preview with its own local journal, no signup and no owner UI. Account license routes remain intact. Owner has no sender domain; do not weaken email verification. A new original dumbbell chest-fly illustration replaced the missing/blurry visual; other schematics remain labeled. Added feedback download/checklist, read-only access deadlines, password sign-out error handling, manifest and removal of unused external stylesheet requests. Typecheck/build and all 10 validation scripts passed; mobile viewport actually verified at 390x844. Browser journal persistence/workout logging/local report download passed. Deployment pending live confirmation. Physical camera testing and SMTP delivery remain unverified. Do not call public paid launch ready.
