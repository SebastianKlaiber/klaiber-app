# klaiber.app

Personal website of Sebastian Klaiber — Flutter developer and creator of [TasteBuddy](https://taste-buddy.app), built with Dart and [Jaspr](https://jaspr.site) (`mode: static`) and hosted on Netlify at [klaiber.app](https://klaiber.app).

## Requirements

- **Dart SDK `3.13.7`** (matching Flutter `3.47.9` in `.fvmrc`, required by `jaspr_builder ^0.23.5` + `build_web_compilers ^4.8.5`)
- **`jaspr_cli 0.23.5`**:
  ```bash
  dart pub global activate jaspr_cli 0.23.5
  ```

## Local Development

```bash
make deps
make analyze
make serve
```

## Build & Verify

```bash
make build
make verify
```

Static output is generated into `build/jaspr/`.

## Netlify Deployment

Netlify builds use `netlify.toml` and `scripts/netlify-build.sh`, which pins Dart `3.13.7` and `jaspr_cli 0.23.5`, runs `jaspr build`, and publishes `build/jaspr`.

To deploy manually via the Netlify CLI:

```bash
make deploy
make verify_live
```
