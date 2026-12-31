# cosmic-alpental-theme

Alpental dark and light themes for Cosmic Desktop Environment.

## Usage

Use the import option in **Settings → Desktop → Desktop Options → Window Appearance** to load `themes/Alpental-Dark.ron` or `themes/Alpental-Light.ron`.

## Prerequisites

- Install the [veneer-theme](https://github.com/ascarter/veneer-theme) CLI used to build the theme assets:
  ```sh
  cargo install --git https://github.com/ascarter/veneer-theme
  ```
- Install [just](https://just.systems) for running the task recipes:
  ```sh
  brew install just
  ```

## Build

Generate the compiled theme files:

```sh
just build
```

The output ends up in `themes/` as `Alpental-Dark.ron` and `Alpental-Light.ron`.

## Design

Alpental is built around a high-usability palette principle: UI chrome stays neutral and achromatic, with color reserved strictly for semantic meaning (errors, warnings, success states). The accent color is a neutral gray to avoid COSMIC's hardwired use of `accent` for selected text and focus indicators bleeding chromatic color into everyday interface elements.

## COSMIC compatibility

The palette matches the Alpental Zed project. Both backgrounds use the Zed
editor surface (#FAFAFA and #151515). The desktop uses neutral focus accents
and preserves the Alpental status colors. Edit the templates in `src/` and
regenerate with `veneer build src themes`.

COSMIC Settings 1.12 accepts the original floating-point colors but exports
eight-digit hex. The templates now use that representation. The old
`is_frosted` flag was ignored. Medium frosting applies to the system interface, panel and applets,
leaving ordinary and maximized windows opaque.

On Fedora with COSMIC Settings and dbus-run-session, run `bash verify.sh`
to check names, colors and frosting after import and export in a temporary
home. This does not change the active desktop.
