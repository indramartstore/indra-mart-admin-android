INDRA MART ADMIN ANDROID - BUILD GUIDE

1. GitHub repository me is ZIP ke andar ki sabhi files/folders upload karein.
2. .github/workflows/build-admin-apk.yml ko bhi upload karna zaroori hai.
3. Upload ke baad GitHub > Actions kholen.
4. 'Build Indra Mart Admin APK' workflow select karein.
5. 'Run workflow' dabayein (push par workflow khud bhi chalega).
6. Build successful hone par run ke neeche Artifacts me 'Indra-Mart-Admin-APK' download karein.
7. ZIP artifact extract karke app-debug.apk install karein.

NOTE: Ye initial debug wrapper build hai. Native FCM background push notifications abhi integrate/test nahi ki gayi hain.
Public repository me Firebase service-account JSON, private keys, passwords ya secrets upload na karein.
