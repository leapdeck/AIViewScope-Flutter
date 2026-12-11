# AI Model Viewscope (Flutter)

Flutter web version of [AIViewScope](https://github.com/leapdeck/AIViewScope) — estimate GPU RAM needs and explore the world of AI models. Live at [leapdeck.github.io/aiviewscope](https://leapdeck.github.io/aiviewscope/).

## Features

- **Memory Calculator** — estimate GPU RAM needed for an LLM (parameters, precision, overhead)
- **AI Model Catalog** — 70+ models with parameter size, license, launch date, and links
- **Filters** — license type, model size, and time period; selections persist via `shared_preferences`
- Flip-card UI matching the iOS app, glass-style model cards, globe links open in a new tab

## Build

```bash
flutter pub get
flutter build web --base-href /aiviewscope/
```

Deploy the contents of `build/web/` to `leapdeck.github.io/aiviewscope/` on GitHub Pages.

## License

MIT — see [LICENSE](LICENSE).
