# Heartland 2027 app

The Heartland Festival 2027 companion app (*Between the lines / Mellem linjerne*, 10–12 June 2027, Egeskov). React + Vite + Tailwind.

## Open it online

**<https://shr1cky.github.io/Heartland/>** works on any computer or phone, with nothing to install. It updates automatically a minute or two after a change lands on `main` (see `.github/workflows/pages.yml`).

## Run it on any computer

1. Install **Node.js** (the LTS version) from <https://nodejs.org>.
2. Get the code: on GitHub, open **Code → Download ZIP** and unzip it, or clone it:

   ```bash
   git clone https://github.com/Shr1cky/Heartland
   ```

3. Start it:
   - **Mac:** double-click `start.command`. If macOS says it can't be opened, right-click it, choose **Open**, then **Open** again (only needed the first time).
   - **Windows:** double-click `start.bat`.
   - **Terminal (Mac/Linux):** `./start.command`

The first run installs what the app needs (about a minute). The app then opens at <http://localhost:8443>. Keep the window open while you use it; close it to stop.

To use another port: `PORT=5173 ./start.command` (Mac/Linux) or `set PORT=5173` before `start.bat` (Windows).

Phones on the same Wi-Fi can open the app too, using the "Network" address the window prints.

## For development

See [docs/HANDOFF.md](docs/HANDOFF.md) for the brand rules, where things live and how to check work.
