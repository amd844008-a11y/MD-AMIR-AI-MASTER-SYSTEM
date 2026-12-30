# आगे के तकनीकी चरण

## चरण A — ऐप चलाना
- Flutter प्रोजेक्ट बनाना और main.dart बदलना।
- Android emulator या USB debugging से फोन पर चलाना।
- स्क्रीन आकार और हिंदी फ़ॉन्ट जाँचना।

## चरण B — असली हिंदी आवाज
- Android microphone permission जोड़ना।
- speech_to_text या Android speech recognizer जोड़ना।
- text_to_speech जोड़ना।
- माइक्रोफोन शुरू/बंद करने की स्पष्ट स्थिति दिखाना।

## चरण C — AI कमांड सर्वर
- FastAPI backend
- लॉगिन और मालिक की पहचान
- कमांड वर्गीकरण
- प्रत्येक कार्रवाई के लिए अनुमति नीति
- audit log

## चरण D — कनेक्शन
- YouTube Data API/OAuth
- Meta के आधिकारिक उपलब्ध API
- वीडियो जनरेशन प्रदाता
- बैंकिंग: केवल बैंक/अधिकृत प्रदाता का वैध API
- Angel One: आधिकारिक SmartAPI और लागू सुरक्षा/नियम

## सुरक्षा
- API keys केवल server-side secret manager में।
- मोबाइल ऐप में स्थायी secrets नहीं।
- हर वित्तीय कार्रवाई पर दोबारा पुष्टि।
- पहले paper trading और test environment।
