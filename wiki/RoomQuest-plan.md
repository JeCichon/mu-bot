# Room Quest — phase plan (updated Nov 26, 2026)

The idea: **Home** (the house map) is the front page and the forum's centre. Your room is your character sheet — equipment, stats, personality.

| Phase | What | Status |
|---|---|---|
| 0. Stability | One master house map in Supabase; every device loads it; saved label; conflict choice instead of silent overwrite; sign-in page when signed out | v0.14–0.15 |
| 1. Home page | Home is the first screen (title **Home**, "House map" under it). Tap a room → small card (owner, size, measured; your own room has **Enter room**, done in v0.16). Top-right app-style menu opens a right-hand side bar: people in the house, chores (later), your room's objects. Rename "House map" → "Home" | in progress |
| 1.1 Save-to-apply editing | Admin edits the house map in an Edit mode and must Save (v0.16). Same idea for room walls: changes shared to the house map only when you save / leave edit mode | house map (v0.16) and room shape (v0.17) both done |
| 2. Sister fully in (v0.19: her room is simply there — "Unlock my door", no setup quiz; signed-in people open on Home) | Easy sign-in, her room works like yours, her shape flows to the house map (v0.13) | built; she hasn't signed in yet |
| 1.2 Tasks side bar | Top-right dots button opens a right-hand side bar. v0.18: personal **Tasks** — "keeps fresh" tasks (blue → red over N days, optionally colouring a piece in your room, blink when overdue, history of when/gaps) and checklist items with optional time goals ("Animate — 2 h") | v0.18 built |
| 1.3 Tasks, more | Shared-space tasks with who/when; assign to someone (by agreement); room-level colour on the house map; rewards/stamps; people list + room objects in the side bar (needs a Supabase table for shared tasks) | later |
| 2.5 Onboarding | Calm first-run for her: one big action per screen, 3-step sign-in card. **Simpler sign-in: add "Sign in with Google" next to the email code** (needs a Google provider set up in Supabase) | next after Phase 1 |
| 3. Fill the house | Brother's room measured, parents' room, then levels (downstairs, front door) | later |
| 4. Look & feel | Thick hatched walls, floor textures (wood, tile), Blueprint toggle, catalog pictures, PNG uploads (posters, book covers), click a pile from Room mode and jump to Pile mode | later |
| 5. Engagement | Sims/Zelda ideas: fog on unexplored rooms, keys, build vs live modes, level-ups (equipment / stats / personality) | later |
| 6. Together | Private + shared chores (with a location), chat on Home | later |
| 7. Extras | In-app Feedback page (like the Lodge's feedback.html), mom on Android/laptop, Tricknologic/Lodge link, LiDAR import, blueprint underlay if a flat photo works | someday |

Notes
- Privacy stays as is: furniture never leaves your room; private rooms show an outline only.
- Lodge mobile chat won't scroll on iPhone — keep Home light; avoid a heavy chat widget.


## Next up (Nov 27)
1. Sign-in experience — "Continue with Google" button built in v0.20; needs the Google Cloud + Supabase setup (see google-signin-setup.md).
   Then: who sees furniture shapes in each room (default shown, per-room hide switch).
2. Every shared room enterable — start with the Bathroom.
3. Fine-tune task creation (and smooth the color-change preview).

## Long-term
- Use the space around personal rooms like a whiteboard: sticky notes, sections to move things together, arrows pointing at parts of a room.


## v0.21 (Nov 28) — shared rooms you can enter
- Corner pins 📌 in the house-map wall editor (pinned corners never move or drag; typing a wall length moves the far corner, or the near one if the far one is pinned).
- Enter a shared room from its card. Bathroom starts with the measured counter (2 sinks), shower, toilet and trash can.
- Each thing remembers who placed it, which way it faces, and whether it is owned (only the owner moves it). Walls are locked; members send the admin a change request.
- Contents live in the cloud table `household_fixtures` (run `supabase_household_fixtures.sql`).
- Next: hallway, then shared tasks on fixtures, a "pin angle" option for corners, pins in the personal room editor, hide/show Tasks button for the sister until the Tasks UX phase.

## v0.22 (Nov 30) — Phase A: tap anything, anywhere
- In any mode, tapping a piece of furniture, a pile or a spot selects it and jumps to its mode (furniture → Room, pile → Piles, spot → Spots). In Sort/Clean, pile and spot taps still open their menu.
- Spots and piles win over furniture; tapping the same spot again picks what's underneath.

## Coming phases (agreed Nov 30)
- **B: Systems menu** (per device): touch-and-hold / right-click menu, single-tap-on-floor menu, two-finger-tap undo, Tasks button on/off, furniture visibility. Every object gets its own tap menu. Right-click create furniture/pile/spot/task; furniture → round, add task. Look at Procreate's gesture settings for more options.
- **C: Fridge** (Saeoola HLBCD90, pink, 17.6 W × 18.3 D × 33.9 H in, 2 doors, 3.2 cu ft, freezer 0.7 cu ft): shelved container, adjustable shelves/door bins/crisper/freezer box, food with expiry colors (blue→red, blink when past). Later: drawers and closets.
- **D: Barcode scanner**: books first (cover, author, genre, pages→size, notes), then food and care items. "Add to Great Library" checkbox → draw 3 random cards or pick them (library_entries + library_card_assignments live in the separate Great Library Supabase project).

## v0.23 (Nov 30) — Phase B: Systems + menus + gestures
- ⚙ Systems dialog (per device): right-click menu, touch-and-hold menu (+ hold time), tap-empty-floor menu, two-finger-tap undo, three-finger-tap redo, calm colors (no blinking), show/hide Tasks button, reset.
- Menu: right-click / hold on furniture, pile or spot gives that object's own menu (edit, round/rect, turn 90°, add task, add spot, duplicate, remove); on the floor: add furniture, large item, pile, spot, task.
- Ideas not yet built: left-handed panel, confirm-before-delete, bigger undo history, grid-snap size.

## Fridge measurements (Justin's estimates, Nov 30)
- Freezer box ~7.3 in tall. Top of fridge to top shelf ~8 in. Bottom of fridge to bottom shelf ~8 in. Bottom to top shelf ~11 in. Door: top shelf is ~13 in above the bottom shelf. Photos in wiki/RoomQuest/Appliances/Fridge (4 new ones to read in Phase C).

## Great Library export (idea, Option 1)
- A Books section with an "Export for the Great Library" button: pick books, get a .sql file (INSERT into library_entries + library_card_assignments) to run in the Great Library Supabase project.

## v0.24 — Phase C: the fridge (2026-12-01)
- "+ Mini fridge" (panel, or right-click floor) adds the Saeoola HLBCD90 at true size (17.6 x 18.3 x 33.8 in), pink outline.
- Any furniture can "Make this a fridge / food shelf". "Open it" shows a cutaway: freezer box, top/middle shelf, crisper, door bins (heights from Justin's photo estimates). "Edit shelves" renames / re-heights / adds / removes shelves.
- Food: pick a preset (milk 7d, yogurt 14d, leftovers 4d…) or type days. Chip goes blue → red, blinks when past; "Used it up", "Bought fresh", "Toss". All undoable. Stored in S.stock (syncs with personal data).
- Fridge on the map/3D takes the colour of its worst item; Tasks sidebar lists "Food to use soon"; late badge counts overdue food.
- Next: drawers/closets reuse the same container; pace-of-consumption reminders; Phase D barcode.

## v0.25 — shared rooms on the house map (2026-12-05)
- Bathroom fixtures (and any shared room's) now show as quiet footprints with their front arrow on the house map, loaded for every bathroom, not only the one you stepped into.
- APPROVED ORDER: (1) bathroom becomes a regular shared room (1a done: house-map footprints; 1b: open it in the normal editor — piles, areas, homes, undo, tap-to-select, right-click) → (2) Areas + Quests unified (spots→areas, tasks→quests; sort/clean/home folded into tap-in-place; modes become Arrange/Play) → (3) Calendar (own Systems tab, per-day private notepad whose bullets can become quests; maybe Google Calendar link) → (4) level items (full→drain; trash fills→spills), weighing pace, shower grime → (5) barcode scanner, hallway.
- Design notes: Quest = actionable (private/shared, rhythm). Calendar shows quests, food expiry, run-out dates, reweigh reminders, events. Level from label size: empty weight = first full weight − label volume×~density; fallback drag-the-liquid slider.

## v0.26 — step inside a shared room (2026-12-05)
- Bathroom (any shared room): "🚪 Step inside and arrange it" opens it in the normal editor — furniture, piles, spots, undo, taps, right-click, fridge/containers. Your own room is set aside (VISIT) and untouched; leaving restores it. Personal sync, undo persistence and house refresh are paused while inside.
- Saved to household_fixtures.data {items, reqs, piles, spots}; per-item newest-wins merge with tombstones. Pieces keep the full furniture object in item.f; legacy x/y/w/d/rot kept for house-map footprints.
- Ownership: "Who owns it?" picker (nobody / me / members who have signed in). Owned pieces are visible to everyone, locked for everyone else; edits/deletes by others are discarded on save. Walls stay admin-only on the house map (wall edits inside a visit are not saved).
- Old "Edit what's in the room" fixture editor retired (t34's fixture-edit steps no longer apply).
- Next: step 2 — Areas + Quests.

## v0.27 — magnets (2026-12-05)
- "🧲 Magnet" per piece (panel checkbox or right-click): remembers position + direction; dragging stretches (rubber-band, capped ~7 in) and it springs back on release. Turn/flip buttons re-anchor it; resizing re-anchors. Works inside shared rooms (stored with the piece).

## v0.28 — Areas & Quests, first pass (2026-12-05)
- Words: Spots → Areas, Tasks/Jobs → Quests everywhere users see them (data keys unchanged: S.spots, S.tasks).
- Areas: color picker, name shown under the pin on the map, ring takes the color of its worst repeating quest and blinks when overdue.
- Quests: a "keeps fresh" quest can live on a piece OR an area; area panel has "+ A repeating quest for this area".
- Quests bar now has "In your areas": every due job inside an area with Done ✓ in place (this is the first fold of Clean into Quests).
- STILL TO DO for step 2: areas as drawn regions (rect/free shape, under furniture), Homes unified with areas, sort-in-place on piles, retire the Clean/Sort tabs into Arrange/Play, quest visibility (private/shared) + shared quest list.

## v0.29 — Areas as regions (2026-12-06)
- Areas can be a **region of floor** (rectangle, default 60 x 40 in, color-tinted, dashed edge, name in the corner) drawn UNDER the furniture, or the old **pin**. New areas are regions; existing ones stay pins until switched (Shape chips in the area panel; width/depth in inches; gold dot on the map to stretch).
- Tapping bare floor inside a region selects it; furniture and piles on top win first, taps cycle down to the region. Regions never stick to a piece.
- Region color follows its worst repeating quest (blue → red, blinks overdue) like pins do.
- Open question for Justin: Homes vs Areas — keep separate, but let an area be *named a home* (flag on the area; the home list then includes it). Not built yet.

## v0.30 — areas can be homes; sort at the pile (2026-12-06)
- Area panel: "🏠 This area is a home". Creates a home linked to the area (S.homes entry with areaId; area.home = id); name and color follow the area; a count badge sits on the area (region corner / pin); "Lives here" lists what's put away there. Removing the area retires the home (its items go back to unsorted). Area-homes appear in every home list (Sort, Clean trips, pile items).
- Sorting at the pile: each thing in a pile shows one-tap home chips (tap again to clear; "Not sure" too) — no trip to the Sort tab. Sort and Clean tabs still exist, untouched.
- Not yet: homes inside shared rooms (the bathroom) don't persist — default homes only; area-homes there need the shared store to carry homes. Sort/Clean tabs not yet retired into Arrange/Play.

## v0.31 — Sort becomes "where things live" (2026-12-08)
- Sort tab keeps the one-at-a-time sort quest on top; below it, **Where things live**: every home is a big color swatch ("3 to bring · 5 inside · on Shelf unit"). Tap one to open it: **Needs to come here** (things still in piles — raised to the top, tinted with the home's color, with Put away ✓) and **Inside** (put away, Take out).
- Pointing at a thing (hover; tap on touch to keep it lit) highlights the thing and its pile on the map; opening a home dims everything not headed there and highlights its furniture/area.
- Clean tab left as is (home trips + chores). Idea for later: once this feels right, fold home trips out of Clean and leave Clean for chores/quests.

## v0.32 — Homes tab (2026-12-08)
- Sort tab renamed **Homes**; the one-at-a-time sort quest card is gone. Unsorted things get a grey "No home yet" swatch with one-tap home chips.
- Each home's **Inside** section has "＋ Add items": type a thing, Enter adds it and the box is ready for the next line (multi-line paste works too; Esc/Done closes). Items go straight in as put away (no pile). Undoable. Hook for the book scanner later: scanned books add to a home the same way.
- LATER (Justin's wishlist, "spreadsheet hub"): sort homes/lists by most full, most empty, or manual (drag to reorder); level bars that start small and grow as they fill; more spreadsheet-like columns on the Homes tab.

## v0.33 – v0.34
- **v0.33** — Clean tab retired (Homes + pile sorting cover it). Tabs: Room · Piles · Areas · Homes.
- **v0.34 — Calendar (private, local).** Floating month in the top-left of the map (collapses to a pill with an overdue badge). Shows quest due dates (repeating quests land on the day they need doing, check quests get an optional *Due date*), area jobs, fridge use-by dates, and plain events you type onto a day. Per-day private notepad: Enter makes a bullet, "→ Quest" turns it into a dated quest. Systems → CALENDAR toggles each source. Stored in `S.cal`.
- Next: quest privacy / shared quests (needs household-level storage), Google Calendar read-only link, weighing pace.
