# Two Lives. One Delta. — Greater Bay Area Term Work

An independent term-work microsite about how everyday life in the Greater Bay Area changed between the 1980s and the 2020s. It sits alongside a faithful clone of the United Carriers homepage, but the term-work page carries its own masthead, palette and navigation — no United Carriers branding.

- **Homepage (faithful clone):** <http://127.0.0.1:8787/>
- **Term work:** <http://127.0.0.1:8787/term-work.html>

The homepage itself is left visually unchanged; the only addition is a **Term Work** link in the overlay menu and footer.

---

## 1. Run it

1. Double-click **`Start Clone.cmd`**.
2. Your browser opens the interactive term work directly: <http://127.0.0.1:8787/term-work.html>.
3. The homepage clone remains at <http://127.0.0.1:8787/>; its menu and footer link to the term work.
4. To stop the server, close the command window or run **`Stop Clone.cmd`**.

The local server is required: the homepage uses JavaScript modules, and the term-work page loads its globe module and image data over HTTP. Opening the HTML file directly from disk may leave parts of the page blank.

Port **8787** is used deliberately, not 3000 or 8000.

---

## 2. What the term work covers

**Assignment:** St. Paul's College, Form 3 Integrated Humanities — CES Component, *Changes in the livelihood of Chinese residents*.

**Chosen aspects (exactly two):**

1. **Consumption Patterns** — ration coupons and state-owned stores in the 1980s vs. e-payment, delivery apps and shopping malls in the 2020s.
2. **Medical & Social Welfare** — barefoot doctors and the collapsed rural cooperative scheme vs. urban hospitals, insurance and the rebuilt safety net.

For each aspect the page includes:

- An authentic 1980s photograph and a 2020s photograph, each with a caption and source.
- A **Why it changed** analysis linked to reform and modernisation.
- A **Would we enjoy the 1980s?** reflection with a scorecard and verdict.
- Statistics and custom charts with sources listed at the bottom.

A 1978–2023 timeline ties the two chapters together. Hong Kong and Macau appear as Greater Bay Area context; the statistical comparison is mainland China unless stated.

Supporting notes:

- Some 1980s images from Qingdao are representative national examples rather than GBA scenes. The captions say so.
- The rural cooperative medical scheme did not survive intact into the 1980s everywhere; the page explains the collapse and the post-2003 rebuild instead of pretending one continuous system existed.
- Shenzhen abolished grain coupons in 1984, which the consumption chapter notes.

---

## 3. Interactions and theme

The page has a pointer playground layered over the reading experience:

- **Dot-matrix headline.** The hero title is rebuilt from hundreds of dots. Move the cursor through the letters and they scatter away, turn orange, then spring back. Click inside the headline for a stronger burst. The **✳ Scatter the headline** button in the hero does the same from the centre, including by keyboard, and a short automatic sweep runs once on the first visit when motion is allowed.
- **Touch scattering.** On a phone or tablet, tap the headline or the **Tap to scatter the letters** button. The dots burst and spring back; no cursor effects are created.
- **Trailing cursor, ripples and sparks.** A small orange dot and a slower ring follow the pointer, grow over links and photographs, and flash on click. Each click also throws a small ring of orange and white sparks. The native cursor stays visible.
- **Magnetic controls.** Header links, the logo, theme toggle, menu button, scroll cue, timeline filters and quiz buttons lean toward the pointer and settle back.
- **Scrambling navigation.** Hover a header or menu label to see its letters resolve from random characters.
- **Tilting photographs.** Non-hotspot photos tip toward the cursor with a moving light sheen.
- **Globe parallax.** The WebGL globe shifts a few pixels against the pointer, giving the hero a shallow 3D feel.
- **Live coordinates.** The coordinates in the hero follow the pointer across the hero area and reset when it leaves.
- **Count-up statistics.** The three headline statistics count up when they enter view.
- **Spotlights.** A soft orange light follows the pointer across timeline entries, quiz questions, scorecard rows, source rows and key cards.
- **Quiz reward.** A perfect 5/5 scrolls the result into view and fires a short orange, white and blue confetti burst.

The pointer effects are intentionally progressive:

- On a coarse-pointer or touch device, the dot headline still works with taps, but the custom cursor, click sparks, tilt, magnetic, scramble and globe-parallax effects are not created.
- Under `prefers-reduced-motion: reduce`, the dot headline starts as a static field and still scatters on hover, tap or via the button, but the automatic sweep, confetti, custom cursor and pointer extras are skipped.
- If the canvas cannot be built, the H1 remains ordinary text and the hint stays hidden.
- All essential content and controls work without any of these effects.

The original interactions remain:

- **Hotspots.** Three markers on each of the two main comparison photographs. Click, tap or press Enter to open a short note; Escape or an outside click closes it.
- **Timeline filters.** Filter the twelve dates by **Consumption**, **Medical** or **Policy**. The live status line confirms what is showing. Some dates belong to more than one category.
- **Quiz.** Five questions with instant right/wrong feedback, a running score, a progress bar and a result panel. Answers lock after the first click; **Reset** starts again.
- **Comparison slider.** Drag, touch or use the arrow keys to wipe between the 1980 and 2020 views.
- **Charts and globe.** Charts animate in on scroll; the WebGL globe rotates over the delta.

**Dark / light mode:**

- Toggle in the header, and again in the slide-out menu.
- The first visit follows the operating-system preference; after that the choice is saved in `localStorage` under `tw-theme`.
- The theme is applied to `<html data-theme="light|dark">` before paint, so there is no flash of the wrong theme.
- Background decorations — a clipped grid, orange and blue ambient glows, two orbit rings and ghost **1980** / **2020** years — shift slightly on scroll. Their scroll parallax is disabled when the system asks for reduced motion.

---

## 4. Put in your group names

Open **`term-work.html`** in any text editor (Notepad, VS Code, etc.) and replace these placeholders everywhere:

| Placeholder | Replace with |
|---|---|
| `[GROUP NO.]` | Your group number, e.g. `Group 5` |
| `[MEMBER 1]` | First member's name |
| `[MEMBER 2]` | Second member's name |
| `[MEMBER 3]` | Third member's name |
| `[MEMBER 4]` | Fourth member's name |

In VS Code: press **Ctrl+H**, enter the placeholder, enter the name, click **Replace All**. Repeat for each placeholder.

The names appear in three places:

- the slide-out menu,
- the brief section, and
- the footer.

If your group has only three members, delete the fourth name and the separator before it (`<span>·</span> [MEMBER 4]`); in the footer, delete the `<br>[MEMBER 4]` line.

---

## 5. Edit the writing

All page copy lives in **`term-work.html`**. Look for comments such as:

```html
<!-- EDIT: replace [GROUP NO.] and the four [MEMBER] placeholders with your names. -->
```

Sections in order:

- Hero — *Two Lives. One Delta.* (cover, unnumbered)
- **00** The brief and team
- **01** Consumption Patterns
- **02** Medical & Social Welfare
- **03** Timeline 1978–2023
- **04** Verdict — *Would we enjoy the 1980s?*
- **05** Quiz — *Did it stick?*
- **06** Sources and credits

Keep image captions next to their images. The assignment requires every image and graph to state what it shows and where it came from.

Styling is in **`css/term-work.css`**; interactions (theme, dot headline, scatter button, cursor effects, hotspots, filters, quiz, globe, charts, comparison slider, menu) are in **`js/term-work.js`**. The page is self-contained and does **not** load the homepage's `site.min.css`.

### After editing CSS or JS

The stylesheet and script links carry a version suffix:

```html
<link rel="stylesheet" href="/css/term-work.css?v=20261124">
<script type="module" src="/js/term-work.js?v=20261124"></script>
```

Bump the suffix (for example `?v=20261125`) after changing those files, or hard-refresh with **Ctrl+F5**. Otherwise the browser may keep serving the cached version.

---

## 6. Replace an image

Images are in **`images/term-work/`**.

1. Put the new image in that folder.
2. Either keep the old filename, or update the `src` in `term-work.html` (search for the old filename).
3. Update the `<img>` element's `width` and `height` attributes to the new image's pixel dimensions. This prevents layout jumps.
4. Update the caption and source line directly below the image.
5. Update **`images/term-work/credits.json`** with the new title, author, licence and source page. This file is documentation for you and the teacher; the page does not read it at runtime.

Use images you have the right to reproduce. Wikimedia Commons images used here are credited in the page's Sources & Credits section. If you swap in a new photo, keep its licence and author in the caption.

Current image inventory:

- `consumption-1980-coupons.jpg`
- `consumption-1980-canton-market.jpg`
- `consumption-1980-department-store.jpg`
- `consumption-2020-guangzhou-mall.jpg`
- `consumption-2020-shenzhen-mall.jpg`
- `consumption-2020-hzmb-pay.jpg`
- `consumption-2020-palm-pay.jpg`
- `medical-1980-barefoot-doctor.jpg`
- `medical-1980-hospital.jpg`
- `medical-1980-hospital-ward.jpg`
- `medical-2020-pku-hospital.jpg`
- `medical-2020-shenzhen-hospital.jpg`
- `medical-2020-guangzhou-hospital.jpg`
- `medical-2020-macau-hospital.jpg`

---

## 7. Print or export to PDF

The print stylesheet forces the light palette, restores the hero headline to ordinary text (no dot canvas, hint or cursor), hides the theme controls, hotspots, timeline filters, quiz and background decorations, and shows every timeline entry regardless of the active filter. Tilt transforms are removed, sections avoid awkward page breaks, and charts are forced to their final state.

- In the browser: **Ctrl+P** → choose **Save as PDF** → A4 → enable **Background graphics**.
- A ready-made 21-page A4 PDF is at **`reference/term-work-print.pdf`**.

To regenerate it after editing:

```powershell
& "C:\Users\LENOVO\AppData\Local\hermes\tools\python-3.14.7+20260901-win32-x64\python.exe" C:\united-carriers-clone\reference\qa_print.py
& "C:\Users\LENOVO\AppData\Local\hermes\tools\python-3.14.7+20260901-win32-x64\python.exe" C:\united-carriers-clone\reference\render_print.py
```

`render_print.py` also produces page previews and contact sheets in `reference/term-shots/`.

---

## 8. Project files

| File | Purpose |
|---|---|
| `index.html` | Faithful United Carriers homepage clone |
| `term-work.html` | The independent term-work microsite |
| `css/term-work.css` | Tokens, themes, layout, interactions and print styles |
| `js/term-work.js` | Theme, dot headline, cursor effects, hotspots, filters, quiz, globe, charts, slider, menu |
| `js/overrides.js` | Adds the Term Work link to the homepage menu/footer |
| `images/term-work/` | Final local images and `credits.json` |
| `reference/term-work.txt` | Extracted assignment brief |
| `reference/term-work-print.pdf` | A4 print export |
| `reference/qa_redesign.py` | Both-theme desktop/mobile interaction checks |
| `reference/qa_content_overflow.py` | Overflow and content screenshots at six widths |
| `reference/qa_contrast.py` | Computed contrast audit in both themes |
| `reference/qa_print.py` | Rebuilds the print PDF |
| `reference/render_print.py` | Renders PDF pages to PNG previews |
| `Start Clone.cmd` / `Stop Clone.cmd` | Local server controls (port 8787) |

---

## 9. Design notes

- **Identity:** *Two Lives. One Delta.* with a split orange delta mark, set in the display and mono faces used by the page. No United Carriers logos, wordmarks or footer credits.
- **Palette:** black `#0a0a0a`, ink `#111`, white, blue `#0016cb`, orange `#ff4d00`, soft grey `#f4f3ef`. Small orange labels on paper use a darker `--orange-ink` (`#c13a00`) so they pass WCAG AA; large display type keeps the brighter orange.
- Orange marks Consumption; blue marks Medical; the timeline uses both.
- The hero globe is a custom Greater Bay Area build using `createGlobe` from the site's own module. Its flight arcs are illustrative.
- The comparison slider works with mouse, touch and keyboard (arrow keys).
- The layout is responsive down to 320 px wide; the overlay menu locks page scroll and closes with Escape.
- The hero dot field samples the rendered BT Steinhart headline into a grid of dots. Pointer repulsion runs on a canvas only while the hero is visible; the H1 text stays in the document for screen readers, search engines and print. Touch taps and the **Scatter the headline** button work without a mouse, and the field still appears under reduced motion while the automatic sweep, confetti and pointer extras are skipped.
- Click sparks, the globe parallax and the magnetic controls are desktop extras; they are not created on touch or reduced-motion setups.
- Lighthouse (desktop, light theme): **Accessibility 100, Best Practices 100, SEO 100**.
- Computed contrast audit: **0 failures in both light and dark themes**.
