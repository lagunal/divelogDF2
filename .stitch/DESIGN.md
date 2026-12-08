# Design System: DiveDataPro Ocean

Mobile dive log app for professional divers. Source of truth: `lib/theme.dart`. UI text is Spanish.

## 1. Visual Theme & Atmosphere
Calm, clean and ocean-inspired. Pale aqua page backgrounds, deep navy for hierarchy, turquoise for active details. Balanced density for a daily-use app with dive cards and statistics. Symmetric, predictable layouts. Restrained motion: short transitions, no decorative loops.

## 2. Color Palette & Roles
Light mode:
- **Pale Aqua Mist** (#F0F4F8) - page background
- **Off-White Blue** (#FBFCFF) - card and container surface
- **Mist Gray** (#DDE3EA) - dividers, secondary containers
- **Near Black Ink** (#1A1C1E) - primary text
- **Slate Gray** (#41484D) - secondary text, metadata
- **Steel Gray** (#71787E) - card borders at 20% opacity
- **Deep Navy** (#023E8A) - primary actions, active states, focus
- **Ocean Blue** (#0077B6) - secondary actions, supporting icons
- **Sand Yellow** (#E9C46A) - small highlights only, never text
- **Alert Red** (#BA1A1A) - errors

Dark mode:
- **Abyssal Navy** (#000814) - page background (never pure black)
- **Midnight Blue** (#001D3D) - card surface
- **Light Mist** (#E1E2E5) - primary text
- **Soft Gray** (#C1C7CE) - secondary text
- **Electric Cyan** (#00B4D8) - primary actions, active states
- **Soft Aqua** (#90E0EF) - secondary
- **Muted Coral** (#F4A261) - small highlights
- **Soft Red** (#FFB4AB) - errors

Header gradient: Deep Navy to Ocean Blue (light); Midnight Blue to Abyssal Navy (dark).

## 3. Typography Rules
- **Family:** Inter for everything.
- **Headlines:** semibold 600, slightly tight tracking. Sizes 24-32px.
- **Titles:** 16-22px, weight 500-600.
- **Body:** 14-16px, regular 400, relaxed line height.
- **Labels:** 11-14px, weight 500, used in chips, buttons and metadata.
- **Numbers** (depth, time, temperature): tabular figures so columns align.

## 4. Component Stylings
- **Buttons:** flat, no glow. Primary filled Deep Navy, secondary outlined. Corners 12px. Minimum 44px tall.
- **Cards:** corners 12-16px, 1px border at 20% opacity, soft neutral shadow. Used for dives and statistics.
- **Stat tiles:** small tinted icon badge, large value, small label below.
- **Inputs:** label above, error below, focus ring in primary.
- **Loading:** skeletons matching the final layout.
- **Empty states:** icon, short Spanish message, one primary action.
- **Icons:** Material icons, at least 20px in controls.

## 5. Layout Principles
- Single column on phones. No horizontal page scroll.
- 16px side margins, 24px between sections.
- Spacing scale: 4, 8, 16, 24, 32, 48px.
- Corner radius scale: 8, 12, 16, 24px.
- Touch targets at least 44px. No overlapping elements.

## 6. Motion & Interaction
- Short Material transitions (about 200ms).
- No infinite decorative animations; only the sync status indicator animates.

## 7. Anti-Patterns (Banned)
- No emojis, no pure black, no neon glows, no colored shadows, no gradient text.
- No invented statistics or sample names; show "-" when there is no data.
- No marketing cliches, no "scroll down" hints or arrows.
- No three equal feature cards across the page body.
- No text on the Sand Yellow accent.
