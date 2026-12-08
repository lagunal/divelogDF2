# Prompt: pantalla Home (DiveDataPro)

Uso: referencia de diseño local. No se envía a Stitch. Basado en `.stitch/DESIGN.md`.

---

A mobile home dashboard for a scuba diver's dive log app. It greets the diver, offers quick access to log a new dive, and summarizes their diving with a short list of recent dives. Calm, clean, ocean-inspired, easy to scan in one hand.

**DESIGN SYSTEM (REQUIRED):**
- Platform: Mobile, mobile-first, single column, 16px side margins
- Theme: Light and dark, clean and calm, no decorative effects
- Light background: Pale Aqua Mist (#F0F4F8) for the page
- Light surface: Off-White Blue (#FBFCFF) for cards
- Primary accent: Deep Navy (#023E8A) for the main action and active states
- Secondary accent: Ocean Blue (#0077B6) for secondary actions
- Tertiary accent: Sand Yellow (#E9C46A) for highlights only, never for text
- Text primary: Near Black Ink (#1A1C1E)
- Text secondary: Slate Gray (#41484D) for descriptions and metadata
- Outline: Steel Gray (#71787E) at 20% opacity for card borders
- Dark background: Abyssal Navy (#000814), never pure black
- Dark surface: Midnight Blue (#001D3D) for cards
- Dark primary: Electric Cyan (#00B4D8) for active states
- Typography: Inter only, bold headings, regular body, tabular figures for numbers
- Cards: 12-16px rounded corners, soft neutral shadow, no colored glow
- Buttons: flat, navy fill for the primary action, outlined for secondary

**PAGE STRUCTURE:**
1. **Header banner:** Ocean gradient banner (Deep Navy to Ocean Blue in light mode, Abyssal to Midnight in dark mode). Greeting "Hola, [nombre]!" in large white bold text, followed by the subtitle "¿Listo para tu próxima inmersión?" in white at reduced opacity. Pinned title bar on scroll.
2. **Quick actions:** Two equal action cards side by side. Left: primary card with an add icon and the label "Nueva Inmersión" in Deep Navy. Right: secondary card with a list icon and the label "Ver Todas" in Ocean Blue.
3. **Statistics:** Section title "Estadísticas". Three stat tiles in one row that fit the phone width without horizontal scrolling. Each tile has a small colored icon, a large value, and a small label:
   - Water icon, value "[inmersiones]", label "Inmersiones", Deep Navy accent
   - Schedule icon, value "[tiempo total] m", label "Tiempo Total", Ocean Blue accent
   - Arrow down icon, value "[profundidad máx] m", label "Máx Prof.", Sand Yellow accent
   Values are real data; never invent numbers. Use "—" when there is no data.
4. **Recent dives:** Section title "Inmersiones Recientes" with a "Ver todas" text link aligned right. Vertical list of dive cards. Each card has:
   - Leading ocean-gradient square with a diving icon
   - Vessel name "[buque]" in bold, location "[lugar de buceo]" below in secondary text
   - Bottom row of three metrics with small icons and uppercase labels: depth "[profundidad]m / PROFUNDIDAD", time "[tiempo]min / TIEMPO", water type "[tipo de agua] / AGUA"
   - Trailing chevron icon
5. **Empty state (when there are no dives):** Centered composition with a diving icon, the title "No hay inmersiones", the subtitle "Registra tu primera inmersión para comenzar", and one primary button "Agregar Inmersión".

**INTERACTION:**
- Tapping a dive card opens its edit screen.
- Pull down to refresh the data.
- Tapping "Nueva Inmersión" opens the new dive form.

**AVOID:**
- Emojis, gradient text, neon glows, custom cursors
- Filler text such as "Desliza hacia abajo" or scroll arrows
- Invented statistics, placeholder percentages, or sample names
- Three equal feature cards in a row on the page body
- Text on the sand accent color
