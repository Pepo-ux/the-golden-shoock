const{app,BrowserWindow,ipcMain}=require('electron'),path=require('path'),fs=require('fs');
// Carpeta "saves" junto al .exe (o junto al proyecto en desarrollo)
const dir=path.join(app.isPackaged?path.dirname(process.execPath):__dirname,'saves'),file=path.join(dir,'save.json');
ipcMain.on('save-load',e=>{try{e.returnValue=fs.existsSync(file)?fs.readFileSync(file,'utf8'):null}catch(x){e.returnValue=null}});
ipcMain.on('save-write',(e,j)=>{try{fs.mkdirSync(dir,{recursive:true});fs.writeFileSync(file,j)}catch(x){}});
app.commandLine.appendSwitch('autoplay-policy','no-user-gesture-required');
let force=false,ready=false,win;
ipcMain.on('exit-ready',()=>{ready=true});ipcMain.on('quit-ok',()=>{force=true;app.quit()});
app.whenReady().then(()=>{win=new BrowserWindow({width:1100,height:720,autoHideMenuBar:true,title:'THE GOLDEN SOCK',icon:path.join(__dirname,'icon.png'),webPreferences:{preload:path.join(__dirname,'preload.js')}});win.loadFile('index.html');
// X de la ventana y Alt+F4 pasan por aqui: se pregunta antes de cerrar
win.on('close',e=>{if(force||!ready)return;e.preventDefault();win.webContents.send('confirm-exit')})});
app.on('window-all-closed',()=>app.quit());
