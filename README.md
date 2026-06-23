# Auralis Atelier

Premium static website demo for a luxury residential architecture studio in Bengaluru, India.

## Files

- `index.html` - complete page structure and SEO metadata
- `styles.css` - responsive editorial layout, typography, and visual system
- `script.js` - mobile navigation, reveal animations, sticky header state, and demo form handling
- `run-local.bat` - Windows helper to run a local preview server
- `netlify.toml` - simple static deploy configuration
- `vercel.json` - clean static deploy configuration

## Run locally

Option 1: open `index.html` directly in your browser. This works because the site is static.

Option 2: on Windows, double-click `run-local.bat` from this folder, then open:

```text
http://127.0.0.1:4173
```

Option 3: if Python is installed and available in your terminal, run this from this folder:

```bash
python -m http.server 4173
```

Then open:

```text
http://127.0.0.1:4173
```

If `python` is not found, try the Windows Python launcher:

```bash
py -3 -m http.server 4173
```

If you are running inside the same Codex desktop environment used to create this demo, this bundled Python path also works:

```powershell
& "C:\Users\adity\.cache\codex-runtimes\codex-primary-runtime\dependencies\python\python.exe" -m http.server 4173
```

## Deploy on Netlify

1. Create a new Netlify site.
2. Use this folder as the publish directory.
3. Leave the build command empty.
4. Deploy.

## Deploy on Vercel

1. Import the folder as a Vercel project.
2. Set the framework preset to `Other`.
3. Leave the build command empty.
4. Set the output directory to `.`. This means "the current project folder", not two dots.
5. Deploy.

## Assumptions

- Next.js was not available in the Codex shell/runtime used to create the demo, so the demo is implemented as clean static HTML, CSS, and JavaScript.
- The contact form is intentionally front-end only and shows a demo thank-you message.
- Project images use remote Unsplash image URLs. If a production client prefers fully controlled assets, replace those URLs with licensed project photography.
