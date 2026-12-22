Indra Mart Admin - Native Android Push Update

Is source package mein:
- Native Capacitor Push Notifications plugin v7 dependency
- Android Firebase google-services.json (com.indramartstore.admin)
- Updated admin.js: Android native FCM registration + web browser fallback
- GitHub Actions workflow: Android APK build aur Google Services Gradle setup

GitHub par upload:
1. ZIP extract karein.
2. Repository ke root mein maujood files/folders ko is package ke same-name files/folders se replace karein.
3. Hidden .github/workflows/build-admin-apk.yml ko bhi replace/add karein.
4. Commit changes karein; GitHub Actions build complete hone dein.
5. Naya APK install karke Admin login karein aur Enable order notifications button dabakar Android permission Allow karein.

Note: Push delivery tabhi kaam karegi jab Supabase admin_push_subscriptions table, send-order-push Edge Function, Firebase service account secret aur orders INSERT webhook pehle se sahi configured hon. Is ZIP mein koi service-account private key nahi hai.
