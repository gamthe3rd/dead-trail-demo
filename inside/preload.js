const { contextBridge, ipcRenderer } = require('electron');
let full = true; ipcRenderer.on('full', (e, v) => { full = v; });
contextBridge.exposeInMainWorld('DTapp', { isFull: () => full, full: () => { full = !full; ipcRenderer.send('full'); }, quit: () => ipcRenderer.send('quit') });