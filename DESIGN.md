---
name: Tonrail
description: The Listening Room — an open headphone remote in slate, frost blue and clear white.
colors:
  primary: "#B9D8ED"
  on-primary: "#102C3D"
  primary-container: "#2C485C"
  ground: "#151E28"
  recess: "#101923"
  plane: "#1C2935"
  field: "#223140"
  raised: "#2B3B4A"
  key: "#354756"
  ink: "#EAF1F6"
  muted: "#AFBFCC"
  outline: "#8296A6"
  divider: "#3A4B5A"
  connected: "#74B884"
  error: "#FF8B7A"
  primary-light: "#285C7A"
  on-primary-light: "#FFFFFF"
  primary-container-light: "#D5E8F5"
  ground-light: "#F2F5F7"
  recess-light: "#E9EFF4"
  plane-light: "#FFFFFF"
  field-light: "#E7EEF3"
  raised-light: "#DFE8EF"
  key-light: "#D6E2EA"
  ink-light: "#17232D"
  muted-light: "#4E6373"
  outline-light: "#718797"
  divider-light: "#C9D6E0"
  connected-light: "#2F7A42"
  error-light: "#B3261E"
typography:
  headline:
    fontFamily: "Archivo, sans-serif"
    fontSize: "32px"
    fontWeight: 600
    lineHeight: "40px"
    letterSpacing: "-0.6px"
  headline-medium:
    fontFamily: "Archivo, sans-serif"
    fontSize: "28px"
    fontWeight: 500
    lineHeight: "36px"
    letterSpacing: "-0.7px"
  headline-small:
    fontFamily: "Archivo, sans-serif"
    fontSize: "24px"
    fontWeight: 600
    lineHeight: "32px"
    letterSpacing: "-0.3px"
  title:
    fontFamily: "Archivo, sans-serif"
    fontSize: "22px"
    fontWeight: 600
    lineHeight: "28px"
    letterSpacing: "-0.2px"
  section:
    fontFamily: "Archivo, sans-serif"
    fontSize: "16px"
    fontWeight: 600
    lineHeight: "24px"
    letterSpacing: "0px"
  body:
    fontFamily: "Archivo, sans-serif"
    fontSize: "16px"
    fontWeight: 400
    lineHeight: "24px"
    letterSpacing: "0.1px"
  body-medium:
    fontFamily: "Archivo, sans-serif"
    fontSize: "14px"
    fontWeight: 400
    lineHeight: "20px"
    letterSpacing: "0.1px"
  body-small:
    fontFamily: "Archivo, sans-serif"
    fontSize: "12px"
    fontWeight: 400
    lineHeight: "16px"
    letterSpacing: "0.2px"
  label:
    fontFamily: "Archivo, sans-serif"
    fontSize: "14px"
    fontWeight: 600
    lineHeight: "20px"
    letterSpacing: "0.3px"
  label-small:
    fontFamily: "Archivo, sans-serif"
    fontSize: "11px"
    fontWeight: 600
    lineHeight: "16px"
    letterSpacing: "0.3px"
rounded:
  control: "16px"
  scene: "18px"
  selector-track: "20px"
  plane: "24px"
  dialog: "28px"
  sheet: "30px"
spacing:
  xs: "4px"
  label-gap: "6px"
  sm: "8px"
  key-gap: "10px"
  md: "12px"
  icon-gap: "14px"
  gutter: "16px"
  lg: "24px"
  section: "28px"
  bottom: "32px"
components:
  button-primary:
    backgroundColor: "{colors.primary}"
    textColor: "{colors.on-primary}"
    typography: "{typography.label}"
    rounded: "{rounded.control}"
    padding: "14px 18px"
  button-outlined:
    backgroundColor: "transparent"
    textColor: "{colors.ink}"
    typography: "{typography.label}"
    rounded: "{rounded.control}"
    padding: "14px 16px"
  button-text:
    backgroundColor: "transparent"
    textColor: "{colors.ink}"
    typography: "{typography.label}"
    rounded: "{rounded.control}"
  panel:
    backgroundColor: "{colors.plane}"
    rounded: "{rounded.plane}"
  input:
    backgroundColor: "{colors.field}"
    textColor: "{colors.ink}"
    rounded: "{rounded.control}"
  chip-selected:
    backgroundColor: "{colors.primary}"
    textColor: "{colors.on-primary}"
    typography: "{typography.label}"
    rounded: "{rounded.control}"
    padding: "10px 6px"
  selector-track:
    backgroundColor: "{colors.recess}"
    rounded: "{rounded.selector-track}"
    padding: "4px"
  selector-thumb:
    backgroundColor: "{colors.primary-container}"
    textColor: "{colors.ink}"
    typography: "{typography.label}"
    rounded: "{rounded.control}"
  navigation:
    backgroundColor: "{colors.plane}"
    textColor: "{colors.muted}"
    height: "76px"
---

# Design System: Tonrail

## Overview

**Creative North Star: "The Listening Room"**

An open, one-handed headphone remote: slate grounds, broad tonal planes, frost-blue controls and clear white light-mode surfaces. Archivo, native Material 3 affordances and explicit connection feedback keep the interface calm and direct. This code-led original replaces the anthracite/orange Regie panel; it is not a comp or catalog-board reproduction.

The build retains the independent Tonrail identity, generic drawn headphones, dark default and supported light theme. Its existing orange grille logo remains an identity asset, not the UI's primary accent. Acoustic paths replace the old animated noise grille; perforations still belong to the logo, headphone illustration and EQ reference grid.

**Key Characteristics:**
- Broad, borderless tonal planes; selective outlines on controls and keys.
- Frost-blue actions and selections; green connection feedback.
- Sentence-case section headings and compact functional labels in Archivo.
- Finite acoustic state transitions, not a simulated audio visualizer.
- Native Android navigation, with a rail on wide windows.

Evidence: `lib/ui/theme.dart`, `lib/ui/widgets/panel.dart`, `noise_field.dart`, `eq_editor.dart`, `lib/main.dart` and the screen implementations. Direction: `.impeccable/surfaces/lib-ui-screens-home-screen-dart.md`. Measurements expressed as CSS `px` in the portable frontmatter correspond to Flutter logical pixels (dp), not screenshot pixels; typography follows Material 3 base metrics plus the source overrides.

The `.impeccable/design.json` sidecar extends these tokens with native motion, breakpoints and narrative. Its synthesized tonal ramps are preview aids, not additional app tokens; HTML/CSS samples approximate Flutter components for the design panel and do not replace native behavior.

Documentation images in `docs/screenshots/` are real widget-tree renders produced by `test/screenshots_test.dart` with demo state, bundled fonts and animations disabled: `listen.png`, `sound.png`, `buttons.png`, `device.png`, `presets.png`, `moments.png`, `listen-light.png`, `offline.png`, `listen-large-text.png`, `tablet.png`, `setup.png` and `preset-backup.png`. They are not emulator/device captures, AI-generated images or evidence of hardware behavior. No new shipping raster artwork accompanies this redesign.

## Colors

Cool slate and frost blue become pale blue-grey and white in light mode. Unsuffixed frontmatter tokens describe dark mode; `-light` tokens preserve the corresponding roles.

### Primary
- **Frost Blue / Deep Blue:** primary filled actions, selected controls, EQ curves, focus borders and acoustic paths. The darker primary container supports selector thumbs and the phone navigation indicator.
- **On Primary:** contrasting text on primary fills. Actions are intentionally colored now; the old neutral-action-only rule no longer applies.

### Tertiary
- **Connected Green:** link status, charging marks and the illustration's LED.
- **Error Coral / Error Red:** destructive actions, import errors and low battery. These are semantic colors, not alternate selection accents.

### Neutral
- **Ground / Recess:** scaffold and selector wells.
- **Plane / Field / Raised / Key:** grouped content, inputs, dialogs and raised control faces.
- **Ink / Muted:** primary content and secondary explanations.
- **Outline / Divider:** state rings, field edges, inset row separators and key boundaries.

**The Role, Not Lamp Rule.** Blue can invite an action or report selection; green reports connection or charging, not selection. The retained orange logo does not redefine either role.

## Typography

**Display and body font:** bundled Archivo (400, 500, 600, 700). No separate display face or monospaced family. Material icons are native icon assets, not substitute text characters.

- **Headline:** screen titles and the left-aligned noise-mode readout.
- **Headline Medium:** connection-guide and preset-transfer introductions.
- **Headline Small:** favorite-picker title and splash wordmark.
- **Title:** app bars, dialogs and sheets.
- **Section:** section headings and compact device identity. Moment names use Material `titleSmall` (14/20, 600, no tracking).
- **Body / Body Medium / Body Small:** rows, descriptions and hints; row titles use weight 500.
- **Label / Label Small:** controls and compact operational labels. `Legend` now uses ordinary `labelSmall`, without forced uppercase or wide tracking. Navigation labels use Material `labelMedium` (12/16, 600) with tracking 0.2.

**The Plain Heading Rule.** Sections use readable sentence-case titles, not tracked faceplate legends or decorative eyebrows.

**The Stable Number Rule.** Use the existing tabular-figure treatment for changing numeric readouts such as battery, EQ gains, frequencies and row values.

## Layout

Phone tabs are vertically scrollable single columns with 16dp content gutters. Headers begin at 24dp, with 22dp top and 20dp bottom padding; section defaults provide 28dp above a minimum-48dp heading row and a 6dp gap. Sheets and standalone guide/transfer screens use 24dp horizontal padding. Grouped rows have a minimum height of 64dp, 16dp leading inset and 14dp icon-to-text gap; button-assignment rows use 68dp.

At window width 720dp and above, the shell replaces the bottom bar with a labeled Material navigation rail. Tab content remains centered and capped at 720dp; it does not become a stretched multi-column dashboard. Standalone pushed routes retain their own layouts.

The environment grid is three columns with 8dp gaps, revealed inside the Cancel expansion. Scene heights grow from 84 to at most 140dp with text scaling. Factory presets use two columns, or three when their available width exceeds 520dp. Favorites wrap; Moments scroll horizontally as 156dp-wide keys, with a strip height scaling from 148 to 220dp. The theme sets buttons and icon buttons to a 52dp minimum; native chips and other Material controls retain their own sizing. Preserve the product's 48dp accessibility floor rather than claiming every widget is 52dp.

## Elevation & Depth

Broad planes separate by tone, not decorative outlines or heavy shadows. `Panel` has no border or shadow; app bars, cards and the phone navigation bar explicitly use zero elevation and no tint. Inset row dividers and key outlines remain legitimate functional boundaries.

Slider thumbs use Material elevation 1, rising to 2 when pressed; the selected EQ handle has a soft black shadow at 35% opacity with blur sigma 2. Floating snackbars use elevation 2. Dialogs and sheets retain Material behavior where not explicitly overridden; the system does not impose a universal zero-shadow rule.

**The Tonal Plane Rule.** Group content with broad tonal surfaces; reserve strokes for controls, selection and internal separators rather than outlining every container.

## Shapes

Rounded controls and fields (16dp), scene keys and snackbars (18dp), selector wells (20dp), panels/Moment keys/menus (24dp), dialogs (28dp) and sheet top corners (30dp). Row icon tiles round at 30% of their size. Navigation indicators use Material stadium geometry; circles remain appropriate for detents, status marks and EQ handles.

Control outlines are usually 1dp; scene/Moment selection and input focus use 1.5dp. The keyboard-focused compare control uses 2dp. These state treatments do not imply an outline on the surrounding plane.

## Components

### Buttons and native controls
Filled actions use primary/on-primary with 18dp horizontal and 14dp vertical padding; outlined actions use ink, an outline-variant border and 16dp horizontal padding. Text actions remain ink. Disabled filled actions use the high container tone. Destructive confirmations use error/on-error. Keep Material ink feedback, switches, dialogs, sheets, chips and sliders rather than simulating web controls.

### Panels and settings rows
`Panel` is a borderless tonal surface; `PanelGroup` adds 16dp-inset dividers between rows. `PanelSection` places a normal heading outside the group. Device's library is a sibling section, not a panel inside another panel. Do not wrap a tonal group in a second decorative group.

### Noise selector and acoustic paths
The retained `SlideSwitch` is a native Flutter custom control with tap/drag selection, haptic detents, per-option semantics and a tonal thumb. Its default height is 56dp (60dp for noise family, 52dp for strength), with bounded extra height for scaled text. Thumb travel is 320ms `easeOutQuart`; label transitions are 200ms. Reduced motion makes both immediate.

Five shallow acoustic paths occupy 70dp below the mode readout. Cancel contracts them and Aware opens them; Off/offline settles to the neutral geometry. Mode transitions are finite (600ms, `easeOutCubic`), with a 2dp central stroke and 1dp outer paths. Reduced motion renders the target state immediately. The paths are excluded from semantics because the text and controls communicate state; they never claim to measure microphone or playback activity.

### Favorites, Moments and presets
Favorite presets and Moments appear as action chips under “Within reach”; editing uses a checkbox sheet. Moment keys retain selected edges and a separate star action. Sound's library combines a search field, All/Yours/Favorites chips, factory tuning keys and saved-preset rows. Empty results explain how to recover. Favorite state and currently applied state are distinct.

### Inputs and local transfer
Fields use the container tone, rounded control shape and outline-variant stroke; focus changes to a 1.5dp primary stroke, with primary cursor/selection handles. Preset backup uses native multiline text input, copy/import buttons, visible validation errors with live-region semantics and snackbar confirmation. Clipboard export is explicitly temporary, not a saved backup.

### EQ and reversibility
The log-frequency EQ plot retains its reference dots, zero line, band handles and a 2.2dp primary response curve over a 12% fill. Points show band levels; the curve shows the summed response. Ten-band selection, fine steppers and quick-tone sliders complement direct manipulation. Undo/redo are session controls; Start flat provides snackbar Undo. Compare is press-and-hold for touch, and a reversible toggle for keyboard/accessibility activation; leaving Sound or suspending the app ends comparison.

### Navigation, status and setup
Listen, Sound, Buttons and Device remain the four destinations. The phone bar is 76dp with always-visible labels, 22dp icons, a primary-container indicator and primary selected icon. The wide rail uses Material defaults rather than copying all phone-bar overrides.

Tab changes use a 220ms `easeOutCubic` fade and an 8dp settling translation; hidden tabs retain state but stop ticking. Reduced motion skips that transition. Pushed Android routes use Material fade-forwards transitions. Setup is a three-step native route with progress, Back/Continue/Done and real connection feedback; its invitation can be dismissed and the guide reopened from Device.

Connection status is text plus a green or hollow lamp; searching/syncing may pulse grey at 1100ms, disabled under reduced motion. Battery remains five cells with a textual reading, error coloring at 15% or below and a green charging bolt. Thus the acoustic transition is finite, but not every status animation is.

## Do's and Don'ts

### Do:
- **Do** preserve connection truth and distinct enabled, selected and favorite states.
- **Do** use tonal planes, readable headings and the existing Archivo hierarchy.
- **Do** keep native Android control behavior, semantic activation, text scaling and reduced-motion handling.
- **Do** retain the generic drawn headphones and existing orange identity mark without turning orange into a UI accent.

### Don't:
- **Don't** restore the orange active-state system, tracked-caps section legends or perforated noise animation.
- **Don't** turn acoustic paths into a looping pretend audio meter.
- **Don't** ban all borders, circles, perforations or shadows: functional keys, EQ, native controls and retained identity artwork use them.
- **Don't** add decorative eyebrows, nested tonal panels, text-character icons or headphone-maker trade dress.
