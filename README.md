# THE GOLDEN SOCK — ruleta rusa táctica con calcetines

## Jugar / itch.io
- Sube `the-golden-sock.zip` a itch.io como "HTML" (index.html en la raíz) o abre `index.html` en el navegador.
- Ejecutable (.exe/.app/AppImage): `npm install && npm run dist` (usa Electron).

## Windows
- **Jugar.bat**: doble clic y se abre el juego como aplicación (ventana propia, usa Edge o Chrome). No necesita instalar nada.
- **construir-exe.bat**: genera un `the-golden-sock.exe` real (necesita Node.js e internet la primera vez). Resultado en `dist\\the-golden-sock-win32-x64`; esa carpeta se puede comprimir y repartir.

## Casino
Jugar > Casino: cara o cruz, tragaperras, ruleta de la suerte (gira por 25 monedas), dados, rasca y gana (se rasca con el ratón o el dedo) y Plinko. Apuestas de 10 en 10, probabilidades visibles arriba a la izquierda. Los premios gordos dan 5 cosméticos exclusivos (marcados con ⭐ en el inventario) que no se venden en la tienda.

## Reglas
- Escopeta con 4-8 cartuchos mezclados (reales y de fogueo); se muestra cuántos hay de cada tipo.
- En tu turno disparas a un rival o a ti mismo. Fogueo contra ti = repites turno. 5 vidas.
- Cada ronda, todos votan 1 de 3 modificadores de caos (doble daño, fogueo curativo, sentido inverso, rayos X). Gana la mayoría; empate al azar.
- Historia: 60 niveles con historia, diálogos y jefes (niveles 5, 10, ... 60: 12 jefes; cada jefe revive una vez más fuerte), la IA pasa de disparar al azar a contar cartuchos y calcular probabilidades. Rangos: A < C < D < S < SS (tiempo, vida, eficiencia). Las monedas dependen del nivel y del rango.

## Online (2-5 jugadores, código de 5 caracteres)
- Usa PeerJS (WebRTC): el host crea sala, los demás entran con el código. Sin servidor propio; necesita internet para el broker público.
- Servidor propio en LAN: `npx peer --port 9000` y pon `const PEER_OPTS={host:'IP_DEL_PC',port:9000,path:'/'}` en index.html. Sirve también la página por red local (`npx serve .`).
- Para probar: abre dos pestañas, crea sala en una y únete con el código en la otra.

## Idiomas
Añade un objeto en `L` y una entrada en `LANGS` dentro de index.html.

## Icono
`icon.ico` / `icon.png`. `crear-acceso-directo.bat` crea un acceso directo con icono en el escritorio; el .exe generado con construir-exe.bat ya lleva el icono.

Cada nivel completado guarda tu mejor rango (A < C < D < S < SS), visible en la lista de niveles.

## Guardado (carpeta saves)
- Con **Jugar.bat** o con el **.exe**, el progreso se guarda automaticamente en `saves/save.json` (junto al juego). Si borras el archivo se pierde todo y al abrir el juego se crea uno nuevo.
- Jugar.bat arranca un mini servidor local (servidor.ps1, PowerShell de Windows) que se apaga solo ~30 s despues de cerrar la ventana.
- Si abres index.html con doble clic o lo subes a itch.io, el navegador no puede escribir en carpetas: ahi se usa el almacenamiento del navegador.
- Si instalas el .exe en una carpeta protegida (Archivos de programa) puede no tener permiso para crear `saves`; usa una carpeta normal.

## Logros
Menu > Logros: 16 logros. Al desbloquear uno aparece un aviso arriba con su icono (un objeto, nunca una cara) y suena un jingle. Se guardan en save.json.

## Musica de jefes y alerta de vida
Cada uno de los 12 jefes tiene su propia cancion (solo suena durante su pelea; fuera vuelve el tema normal). Con 1 corazon la pantalla parpadea lentamente en rojo; al curarte se ilumina en verde unos segundos.
