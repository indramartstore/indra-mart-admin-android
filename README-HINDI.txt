INDRA MART ADMIN V2 — WEBSITE + ANDROID APK

यह नया Admin Panel उसी Supabase project और existing tables का उपयोग करता है।
इसमें मौजूदा Admin Login, Product Edit/Add/Hide, Category management, Orders,
Store Settings और Admin notification flow रखा गया है।

V2 सुधार:
1) Products को 1,000-1,000 के pages में fetch करता है, ताकि Supabase की default
   1,000-row response cap के कारण Products गायब न हों।
2) Admin dashboard पर Price Not Set count दिखाता है।
3) Price Not Set / Price Added filter जोड़ा गया है।
4) बिना Price वाले Products सूची में सबसे नीचे रहते हैं।
5) Product list को 50 rows प्रति page में दिखाता है ताकि फोन पर उपयोग आसान रहे।

WEBSITE DEPLOY:
- GitHub repository में इस ZIP की files upload/replace करें (root folder में).
- GitHub Pages enable करें; config.js में मौजूदा Supabase URL + publishable key है.
- GitHub Pages URL पर index.html खुलेगा.

ANDROID APK BUILD:
- Repository को GitHub पर push करें.
- Actions > Build Indra Mart Admin APK > Run workflow.
- Build पूरा होने पर Actions artifact 'Indra-Mart-Admin-APK' डाउनलोड करें.
- यह workflow debug APK बनाता है; Play Store release के लिए अलग signed release build चाहिए.

सुरक्षा:
- Browser APK में केवल Supabase publishable/anon key रखें.
- service_role / sb_secret key कभी ZIP, GitHub या APK में न डालें.
- Admin access Supabase Auth + profiles.role='admin' से नियंत्रित है.

महत्वपूर्ण:
- Product loading का pagination fix source में लागू है; live database की वास्तविक row
  count login करके ही verify होगी.
- Category images/subcategories के लिए मौजूदा DB schema की जाँच और अलग migration
  आवश्यक हो सकती है; इस build में कोई database schema destructive change नहीं है.


V3 CATEGORY PHOTO + BEAUTY UPDATE
1) Supabase Dashboard > SQL Editor खोलें।
2) CATEGORY-IMAGES-AND-BEAUTY.sql फाइल का पूरा SQL paste करके Run करें।
3) Admin Panel refresh करें > Categories खोलें।
4) हर category के सामने Add photo / Change photo दबाकर HTTPS direct image URL डालें।
5) Beauty & Cosmetics category SQL चलाने के बाद अपने आप दिखाई देगी।

नोट: इस update में category photo URL save करने की सुविधा है। Photos के direct HTTPS links आपको देने/चुनने होंगे; कोई बाहरी catalogue अपने आप copy नहीं होता।
