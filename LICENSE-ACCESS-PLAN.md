# FitTrack access by license code

Owner decisions: dedicated FitTrack Supabase project in Stavo; paid access is lifetime. Family testers receive free codes issued by the owner. Payment is handled manually before the owner issues a paid code; automatic checkout is not part of this flow.

## Customer flow

1. Create and verify an email account, then sign in.
2. Enter the owner's access code.
3. The server validates and atomically claims the code for that account. A code cannot be claimed by another account.
4. The account can use the app without entering the code again, including after changing device.
5. Access is checked on sign-in and periodically while the app is open. Revocation removes future online access.

Lifetime means no scheduled expiry, subject to the service remaining available and the published terms. It does not mean offline copy protection. A downloadable frontend and local computer-vision model cannot be made impossible to copy by adding a license screen. Paid server features must also check entitlement on the server.

## Owner controls

- Issue separate free tester and paid lifetime codes.
- Use cryptographically random codes (at least 128 bits of randomness); store hashes rather than readable codes.
- Record issue date, claim date, account, free/paid status and revocation date.
- Return the plain code only on creation; never expose the full license list or code hashes to customers.
- Revoke a code or its entitlement when necessary, with an audit trail.
- Do not accept a frontend checkbox or editable user metadata as proof of payment or administrator rights.

## Database and service requirements

Private license and redemption tables, server-only issuance, account-bound entitlements, authenticated redemption with an atomic transaction, rate limiting per account and IP, and row-level security for each customer's own server-side data. License errors should not reveal whether an unclaimed code belongs to someone else. Require verified email accounts; never place administrative keys in Vite environment variables.

Keep local fitness records separate by account before allowing shared-device sign-in. Existing localhost data needs an explicit migration/export choice. Do not upload existing fitness records merely because the user activates a code.

## Implementation acceptance tests

- Signed-out redemption denied; unverified account denied.
- Invalid, already claimed and revoked codes denied.
- Simultaneous claims produce exactly one owner.
- Same account may retry its own successful claim safely.
- Lifetime entitlement remains valid without an expiry timestamp.
- A customer cannot issue codes, grant their own access, read another entitlement or list code hashes.
- Revocation is enforced by server features as well as the UI.
- Rate limits withstand repeated attempts and do not reset on page reload.
- Logout removes account access and does not show another user's local records.
- Confirm and test activation on the hosted HTTPS app before issuing real codes.

## Current status — 9 October 2026

Dedicated FitTrack project dyipfnatjippdcsbolox is connected. License schema and restricted RPC functions are deployed. Verified accounts can redeem tester or paid lifetime codes; hashes remain private. Claims are atomic with a persistent account attempt limit. Issuance is owner SQL/server only. Customers cannot issue codes or read license records.

Account creation, sign-in, activation, logout and periodic access checks are implemented. Journals are separated by account. Legacy records are preserved, without silently importing them into a new account; deliberately restore an exported backup when appropriate.

Transactional database tests passed for signed-out denial, invalid codes, activation, same-account retry, another-account rejection, revocation and restricted privileges. Account isolation, journal, fitness, storage and backup tests passed. Typecheck and production build passed. Real email signup and activation remain unverified.

Development Site URL is saved as http://127.0.0.1:3010. Set production HTTPS redirects before release. No real customer codes issued. Owner must create and verify their app account next. Owner management, password recovery, production email delivery, IP abuse controls, hosted validation and media licensing remain release work. Cloud journal sync and automatic payments are not implemented.

## Owner dashboard completed

Settings now includes owner-only issuance of tester/paid lifetime codes, latest 500 licenses with private notes and activation/revocation dates, one-time code display/copy, and confirmation before revocation. The verified owner account is enrolled in a private owner table. Membership cannot be changed by customer metadata. Private audit records capture issuance and revocation. The browser uses the publishable key only.

Authenticated-role transaction tests passed for owner recognition, issuance, redacted listing, revocation, and rejection of non-owner issuance/listing/revocation. Test records rolled back; the owner's original activated tester license remains active. Typecheck and build passed. Full signed-in browser interaction with the dashboard still needs verification on the owner's browser. Never retry issuance blindly after connection loss: inspect the list first; a lost one-time code can be revoked and replaced.
