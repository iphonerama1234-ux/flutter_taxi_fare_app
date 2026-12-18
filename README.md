Flutter Taxi Fare App (แอปคำนวณค่าโดยสารแท็กซี่)
โปรเจ็กต์แอปพลิเคชันคำนวณค่าโดยสารแท็กซี่มิเตอร์ พัฒนาด้วย Flutter ออกแบบในรูปแบบหน้าจอมือถือ (Mobile Layout) โทนสีแดง
📸 ตัวอย่างหน้าจอแอป (Screenshots)
1. หน้า Splash Screen
   
    <img width="298" height="747" alt="p1" src="https://github.com/user-attachments/assets/914c939a-d054-4225-b9a5-5452ca54a7eb" />

2. หน้ากรอกข้อมูลเริ่มต้น

   
   <img width="452" height="675" alt="p2" src="https://github.com/user-attachments/assets/56fabc14-81e1-4edc-a6cb-a5b907029c1c" />
   
3. หน้าแจ้งเตือน (Validate)
   
   <img width="1356" height="992" alt="p3" src="https://github.com/user-attachments/assets/d17d6a2b-594b-4f8e-a5e3-38d1dd8e1a6c" />

4. หน้าแสดงผลลัพธ์
   
   <img width="508" height="779" alt="p4" src="https://github.com/user-attachments/assets/0febb3eb-c695-4a67-8216-3bf46b2c0df4" />
 
✨ ฟีเจอร์หลัก

Splash Screen (SplashScreenUi): แสดงหน้าจอเริ่มต้นเป็นเวลา 3 วินาที แล้วเปลี่ยนไปหน้าคำนวณแบบย้อนกลับไม่ได้

Taxi Fare Calculator (TaxiFareUi):

กรอกระยะทาง (กิโลเมตร) และเวลารถติด (นาที)

ตรวจสอบข้อมูลก่อนคำนวณ (Validation) พร้อมแจ้งเตือนด้วย SnackBar สีแดง

ปุ่ม ยกเลิก สำหรับล้างข้อมูลและรีเซ็ตกลับเป็นค่าเริ่มต้น

แสดงผลค่าโดยสารแท็กซี่รวมในกล่องสรุปด้านล่าง

Custom Taxi Widget (RedTaxiIllustration): วิดเจ็ตวาดภาพรถแท็กซี่โทนสีแดงด้วย CustomPaint โดยไม่ต้องพึ่งไฟล์รูปภาพภายนอก

🧮 สูตรและอัตราการคำนวณค่าโดยสาร
กิโลเมตรที่ 1 (เริ่มต้น): $35.00$ บาท
กิโลเมตรที่ 2 – 10: กิโลเมตรละ $6.50$ บาท
กิโลเมตรที่ 10 – 20: กิโลเมตรละ $7.00$ บาท
กิโลเมตรที่ 20 – 40: กิโลเมตรละ $8.00$ บาท
กิโลเมตรที่ 40 – 60: กิโลเมตรละ $8.50$ บาท
กิโลเมตรที่ 60 – 80: กิโลเมตรละ $9.00$ บาท
ระยะทางเกิน 80 กม. ขึ้นไป: กิโลเมตรละ $10.50$ บาท
ค่ารถติด: นาทีละ $3.00$ บาท
$$\text{ค่าโดยสารรวม} = \text{ค่าโดยสารตามระยะทาง} + (\text{เวลารถติด (นาที)} \times 3.00)$$

📂 โครงสร้างโฟลเดอร์

lib/
├── main.dart                     # จุดเริ่มต้นของแอป และกำหนดธีมสีแดง
├── views/
│   ├── splash_screen_ui.dart     # หน้าจอเริ่มต้น (Splash Screen)
│   └── taxi_fare_ui.dart         # หน้าจอคำนวณค่าโดยสารแท็กซี่
└── widgets/
    └── red_taxi_widget.dart      # วิดเจ็ตวาดภาพรถแท็กซี่สีแดง
🎨 Design Reference (Figma)

Project - flutter_taxi_fare_app

🚀 วิธีรันโปรเจกต์

ติดตั้ง dependencies:

flutter pub get


รันแอปพลิเคชัน:

flutter run

























