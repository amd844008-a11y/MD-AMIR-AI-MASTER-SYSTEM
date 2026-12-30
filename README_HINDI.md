# MD AMIR AI MASTER SYSTEM

यह पहला Flutter Android starter project है। इसमें हिंदी डैशबोर्ड, विभाग कार्ड, कमांड इनपुट, वॉइस बटन का UI और अनुमति-आधारित एक्शन का शुरुआती ढाँचा है।

## जरूरी बातें
- यह अभी प्रोटोटाइप है, तैयार/प्रकाशित ऐप नहीं।
- बैंकिंग, UPI, ट्रेडिंग, YouTube या Facebook का वास्तविक कनेक्शन अभी शामिल नहीं है।
- कोई पासवर्ड, OTP, UPI PIN या API secret ऐप के कोड में न डालें।
- असली भुगतान/ट्रेडिंग से पहले आधिकारिक API, OAuth, सुरक्षा परीक्षण और स्पष्ट पुष्टि जरूरी होगी।

## चलाने के लिए
1. कंप्यूटर पर Flutter SDK और Android Studio इंस्टॉल करें।
2. टर्मिनल में:
   ```bash
   flutter create md_amir_ai_master_system
   ```
3. इस पैकेज के `lib/main.dart` को नए प्रोजेक्ट के `lib/main.dart` से बदलें।
4. `flutter run` चलाएँ।
5. APK बनाने के लिए `flutter build apk --release` चलाएँ।

## अगला विकास चरण
- Android microphone permission और speech-to-text
- सुरक्षित backend (FastAPI)
- OAuth आधारित सेवा कनेक्शन
- audit log और confirmation workflow
