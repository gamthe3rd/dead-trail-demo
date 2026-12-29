// The window Dead Trail runs in. The game's files stay on this computer; nothing is sent or fetched.
const { app, BrowserWindow, protocol, ipcMain, shell, Menu } = require('electron');
const path = require('path'), fs = require('fs');
const ROOT = path.join(__dirname, 'game'), HOME = 'deadtrail://game/index.html';
const TYPES = { html: 'text/html; charset=utf-8', js: 'text/javascript', css: 'text/css', json: 'application/json', png: 'image/png', jpg: 'image/jpeg', webp: 'image/webp', svg: 'image/svg+xml', ogg: 'audio/ogg', mp3: 'audio/mpeg', wav: 'audio/wav', wasm: 'application/wasm', woff2: 'font/woff2', ttf: 'font/ttf' };
app.setName('Dead Trail Demo');
app.setAppUserModelId('com.gam3studios.deadtraildemo');
Menu.setApplicationMenu(null);
app.commandLine.appendSwitch('force_high_performance_gpu');
app.commandLine.appendSwitch('ignore-gpu-blocklist');
app.commandLine.appendSwitch('autoplay-policy', 'no-user-gesture-required');
protocol.registerSchemesAsPrivileged([{ scheme: 'deadtrail', privileges: { standard: true, secure: true, supportFetchAPI: true, corsEnabled: true, stream: true, codeCache: true } }]);
let win = null;
if (!app.requestSingleInstanceLock()) app.quit();
else {
  app.on('second-instance', () => { if (win) { if (win.isMinimized()) win.restore(); win.focus(); } });
  app.whenReady().then(() => {
    protocol.handle('deadtrail', async q => {
      let p; try { p = decodeURIComponent(new URL(q.url).pathname); } catch { return new Response('', { status: 400 }); }
      const f = path.normalize(path.join(ROOT, p === '/' ? 'index.html' : p));
      if (!f.startsWith(ROOT + path.sep)) return new Response('', { status: 403 });
      try { const b = await fs.promises.readFile(f); return new Response(b, { headers: { 'content-type': TYPES[path.extname(f).slice(1).toLowerCase()] || 'application/octet-stream', 'content-length': String(b.length), 'cache-control': 'no-cache', 'access-control-allow-origin': '*' } }); }
      catch { return new Response('', { status: 404 }); }
    });
    win = new BrowserWindow({ title: 'Dead Trail Demo', width: 1600, height: 900, show: false, fullscreen: true, backgroundColor: '#000000', autoHideMenuBar: true, icon: path.join(__dirname, 'icon.ico'),
      webPreferences: { preload: path.join(__dirname, 'preload.js'), contextIsolation: true, nodeIntegration: false, sandbox: true, spellcheck: false, devTools: false } });
    win.once('ready-to-show', () => { win.show(); win.focus(); });
    win.on('page-title-updated', e => e.preventDefault());
    const tell = () => win && !win.isDestroyed() && win.webContents.send('full', win.isFullScreen());
    win.on('enter-full-screen', tell); win.on('leave-full-screen', tell); win.webContents.on('did-finish-load', tell);
    win.webContents.on('before-input-event', (e, i) => { if (i.type !== 'keyDown') return; if (i.key === 'F11' || i.alt && i.key === 'Enter') { e.preventDefault(); win.setFullScreen(!win.isFullScreen()); } else if (i.control && /^[+=0-]$/.test(i.key)) e.preventDefault(); /* no zooming of the page */ });
    win.webContents.setWindowOpenHandler(({ url }) => { if (/^https:\/\//.test(url)) shell.openExternal(url); return { action: 'deny' }; });
    win.webContents.on('will-navigate', (e, url) => { if (!url.startsWith('deadtrail://game/')) { e.preventDefault(); if (/^https:\/\//.test(url)) shell.openExternal(url); } });
    ipcMain.on('full', () => win.setFullScreen(!win.isFullScreen())); ipcMain.on('quit', () => app.quit());
    win.loadURL(HOME);
  });
  app.on('window-all-closed', () => app.quit());
}