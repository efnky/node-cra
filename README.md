# node-cra

Minimal **Create React App** (react-scripts) static build.

- `react-scripts build` → static site in `build/`.
- `Procfile`: `web: serve -s build -l ${PORT:-8080}`.

## Expected on deploy
**CRA (react-scripts) → Procfile `serve -s build` (8080) → ✅ static service.**
The Procfile provides the launch process that statically serves the built app.
