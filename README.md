# RIGHTTRACK

A React/TypeScript fitness journal with an exercise/equipment library and experimental local push-up tracking.

Read [MVP and release audit](MVP-RELEASE-AUDIT.md) for the current feature matrix, verification evidence and launch blockers. Public/paid release is not yet approved by this audit. No deployment has been performed.

## Development

Dependencies are installed in this workspace. To reproduce an installation without lifecycle scripts:

```
npm ci --ignore-scripts
npm run dev -- --host 127.0.0.1 --port 3010
```

Open http://127.0.0.1:3010/. For production, run `npm run build` and host `dist/` over HTTPS. Camera access needs a secure context (localhost is allowed). Include the bundled `public/pose` assets. A phone-shaped preview does not use a physical phone camera.

## Implemented

Today journal; editable measurement history and charts; workout logging; scheduled manual routines; six text-guided workouts and two fixed plans; exercise/equipment guides; dated manual meal macros/fibre; goals; realistic muscle selection; sample coaches; local backup download; on-device pose lines and experimental straight-leg push-up counting.

No accounts, server-backed AI chat, food scanner, smartwatch sync, in-app instructional videos or backup restore. Data is browser-local. Changing devices, clearing site data, or moving to a hosted origin does not carry records over automatically. Backup JSON contains personal fitness data; keep it private.

## Checks

```
npm run typecheck
npm run build
npm audit
```

Workspace verification scripts live in the parent workspace's `work/` directory. Their coverage and real-camera limitations are described in the audit. Static source and dependency scripts were inspected before execution.

## Media

Tiny muscle-poster character crops have been removed from exercise cards; explanations and larger illustrations remain. PHOTO-CREDITS.md, IMAGE-QUALITY.md and REFERENCE-IDEAS.md document source materials. Commercial rights and demonstration accuracy still require review before public release.
