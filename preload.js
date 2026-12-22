const{contextBridge,ipcRenderer}=require('electron');
contextBridge.exposeInMainWorld('bbSave',{load:()=>ipcRenderer.sendSync('save-load'),save:j=>ipcRenderer.send('save-write',j),
onExit:cb=>{ipcRenderer.on('confirm-exit',()=>cb());ipcRenderer.send('exit-ready')},quit:()=>ipcRenderer.send('quit-ok')});
