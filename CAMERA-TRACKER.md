# Live camera coach update

The Pinterest reference shows camera placement guidance, a live joint overlay, a prominent exercise counter, and workout discovery cards. The current implementation supports straight-leg push-ups only.

Changes: the overlay uses separate torso and joint-confidence checks so standing, seated, and partial-body poses can remain visible; the counter retains strict push-up validation. Off-frame joints, low confidence, very compact detections, non-horizontal bodies, and hands not positioned below the shoulders do not qualify. A steady valid position is required for one second before a three-second countdown. Losing position during preparation restarts setup. Workout time begins after preparation.

Verification: synthetic rep sequences cover full cycles, incomplete cycles, stationary frames, tracking loss, body misalignment, compact detections, and cropped limbs. Type checking passes. These checks do not establish accuracy with a physical camera; lighting, angle, clothing, and occlusion still affect estimates. The model cannot guarantee that every false detection is rejected. No video is recorded or uploaded.

