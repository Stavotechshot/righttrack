# RIGHTTRACK testing release — 10 October 2026

Share: https://fittrack-family-beta.netlify.app/test

This is a free adult testing preview. It runs without signup, so testers are not blocked by the current Supabase email restrictions. It is not paid account activation. Account sign-in, license redemption and owner controls remain on the protected account route. Owner controls are not rendered in the preview; all private tables have RLS and no direct anonymous/authenticated table grants, and anonymous users cannot execute license or owner RPCs.

The preview uses its own browser-local journal namespace. It cannot read another account's journal. Records survive reloads and remain on that browser; download and restore backups to move devices. No cloud fitness sync is claimed. Camera processing remains on-device and supports straight-leg push-up counting.

## Delivered in this release

- Final RIGHTTRACK name, original vector logo and favicon.
- Free testing entry with a clear local-data/experimental-tracking notice.
- Mobile navigation and a preview banner that does not cover the bottom navigation.
- Local feedback-report download and practical tester checklist at /support.
- Original sharp dumbbell chest-fly visual, with existing written instructions retained. It is a generated reference illustration, not footage or a certified form assessment. Generic equipment schematics remain explicitly labeled.
- Read-only account checks now time out instead of leaving an endless access spinner.
- Password update no longer silently ignores a sign-out error.
- Removed unused external font and icon stylesheet requests. Decorative Unsplash photography remains disclosed in privacy information.
- Web manifest and locally hosted original logo, anatomy, pose model and WASM assets. No offline operation is promised.

## Validation

Typecheck and production build passed. Production dependency audit: zero reported vulnerabilities at time of check. Tests passed for camera fallback/cancellation/ownership, overlays, push-up cycles and false counts, 54 planner combinations, storage validation, journal, fitness records, backup replacement/rollback, account separation and read-only request deadlines.

Browser checks at 390 × 844: preview entry, navigation, daily-journal save/persistence, workout creation and protected-owner UI absence. The local report download produced righttrack-feedback.txt and a success message. No real email was sent, no new password was entered, and no owner license was revoked. The final deployment must be verified on HTTPS after upload.

## Concrete remaining limits

The owner has no sender domain yet. Supabase's default SMTP cannot deliver general tester/customer confirmation and reset emails. Leave email verification enabled; do not weaken access controls to work around this. Source: https://supabase.com/docs/guides/auth/auth-smtp

Physical internal/external webcams and Android/iOS devices must be exercised by real testers. Synthetic checks cannot certify live tracking accuracy. The app remains a beta until those reports are assessed.

Public paid sales require support/operator details, email delivery, final commercial terms and an agreed payment flow. Current owner-issued paid codes are lifetime; subscriptions, automated payments, AI chat, food-photo scanning, smartwatch support and cloud journal sync are not implemented or advertised as working.

Chest-fly guidance cross-checked against ACE's exercise library; no ACE imagery was copied: https://www.acefitness.org/resources/everyone/exercise-library/21/lying-chest-fly/

Published successfully: Netlify deploy 6ac98efb6d030ce665616063, ready. Hosted /test returned HTTP 200; deployed entry bundle SHA-256 matches the tested local build. Manifest start URL verified as /test.

Layout update published: deploy 6aca01a9200ed95dfa94369f. Grouped sidebar, mobile brand header, constrained desktop content, Profile/Nutrition section tabs, separate routine and handbook views. Typecheck/build passed; desktop and 390px mobile navigation verified.

## Approved silver R emblem

The owner approved the original metallic circular R / flexed-arm emblem on 10 October 2026. Master: public/brand/righttrack-silver-r.png (transparent PNG, 1254 × 1254). Generated using the built-in image-generation tool. Creative brief: a brushed-silver circular badge on charcoal, with a clearly legible R incorporating a sculpted flexed arm; no extra text or watermark. Source inspiration: the Pinterest circular gym badge supplied by the owner. The existing vector files remain archived in the brand folder; active welcome/header/favicon/manifest references use the approved PNG and a text wordmark.

Approved logo published: deploy 6aca031ab3535742255b7823. Hosted preview visibly verified with the new emblem loaded. Master is generated artwork, not trademark clearance.


## Lemon-lime logo refresh

Recolored the approved R / flexed-arm badge using the built-in image-generation edit tool; geometry and charcoal face preserved. Master: public/brand/righttrack-lemon-r.png, transparent PNG, 1254 × 1254. Palette brief: app lemon-lime #BEF264, pale lemon #E4FF9B, deeper lime #82A936, charcoal #101719. The previous silver master remains available. Active brand/header/favicon/manifest references use the lemon version.
