# मोबाइल से APK बनाने का तरीका (बिना कंप्यूटर)

यह पैकेज अभी शुरुआती ऐप प्रोटोटाइप है। इसमें APK बनाने के लिए GitHub Actions की बिल्ड फाइल जोड़ी गई है। APK अपने-आप तभी बनेगा जब आप प्रोजेक्ट GitHub पर अपलोड करके workflow चलाएँगे।

## मोबाइल पर करने के कदम

1. Chrome में `https://github.com` खोलें और अपने खाते में लॉगिन करें। खाता नहीं है तो पहले मुफ्त खाता बनाएँ।
2. `+` दबाकर **New repository** चुनें।
3. Repository का नाम `md-amir-ai-master-system` रखें। **Public** चुनना आसान रहेगा; निजी कोड रखना हो तो Private चुन सकते हैं।
4. **Create repository** दबाएँ।
5. इस ZIP को फोन में Extract करें। ध्यान दें: `.github` नाम का छिपा फोल्डर भी अपलोड होना चाहिए।
6. GitHub repository में **Add file → Upload files** चुनें और ZIP से निकली सभी फाइलें/फोल्डर अपलोड करें। अगर मोबाइल पर `.github` फोल्डर नहीं दिखे, तो फ़ाइल मैनेजर में “Show hidden files” चालू करें।
7. नीचे **Commit changes** दबाएँ।
8. Repository में **Actions** टैब खोलें। `Build Android APK` workflow चुनें और **Run workflow** दबाएँ।
9. बिल्ड पूरा होने पर हरे टिक वाले रन को खोलें। नीचे **Artifacts** में `MD-AMIR-AI-MASTER-SYSTEM-APK` दबाकर APK ZIP डाउनलोड करें।
10. डाउनलोड की ZIP को Extract करें। `app-release.apk` खोलकर इंस्टॉल करें। Android पूछे तो केवल इसी भरोसेमंद अपने बिल्ड की APK के लिए अनुमति दें।

## अगर बिल्ड फेल हो
Actions में लाल निशान वाले रन को खोलें और सबसे नीचे दिखने वाला error/screenshot भेजें। उसी के अनुसार सुधार करेंगे।

## सुरक्षा
- GitHub में कभी OTP, पासवर्ड, UPI PIN, बैंक लॉगिन या Angel One API secret अपलोड न करें।
- इस शुरुआती APK में अभी असली voice recognition या YouTube/Facebook/Banking/Trading कनेक्शन नहीं हैं।
- असली पैसे का लेन-देन या ट्रेड अपने-आप नहीं होगा; पहले आधिकारिक कनेक्शन, परीक्षण और आपकी स्पष्ट मंजूरी जरूरी होगी।
