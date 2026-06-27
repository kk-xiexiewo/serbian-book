Serbian Trainer - phone app version

On this computer:
1. Open start-phone-app.bat.
2. A black window will show an address like:
   http://192.168.x.x:8765/
3. Keep that window open.

On your phone:
1. Connect to the same Wi-Fi as this computer.
2. Open the address from the black window in Chrome or Safari.
3. Android: browser menu -> Install app or Add to Home Screen.
4. iPhone: Safari -> Share -> Add to Home Screen.

This local address is best for checking the phone layout. For a real installable
phone app with offline cache, publish this folder to an HTTPS host first, for
example GitHub Pages, Netlify, Vercel, or your own site. Then open that HTTPS
link on the phone and install it from the browser menu.

Why: phones usually require HTTPS before they allow full PWA install and offline
caching. A local http://192.168... address may only create a home screen shortcut.

Files:
- index.html - the textbook app
- manifest.webmanifest - phone app settings
- service-worker.js - offline cache
- start-phone-app.bat - local phone access launcher
