# Lab L3 · answers.md (TH)

ชื่อ-สกุล: Ratthanan Yidnorradin
รหัสนักศึกษา: 67106716
ลิงก์ repo: https://github.com/Ratthanarn-Yidnorradin/lab03_register

## Q1 · Requirement → โค้ด

เลือก AC3 (Student ID ต้องเป็นตัวเลข 7–10 หลัก)

ในไฟล์ `lib/validators.dart` ฟังก์ชัน `validateStudentId()` ตรวจสอบตามลำดับดังนี้

```dart
if (text.isEmpty) return 'Required';
if (!_digits.hasMatch(text)) return 'Digits only';
if (text.length < 7 || text.length > 10) {
  return 'Must be 7–10 digits';
}
```

บรรทัด `_digits.hasMatch(text)` ตรวจว่าข้อมูลมีเฉพาะตัวเลข ส่วนเงื่อนไข `text.length < 7 || text.length > 10` ตรวจว่ารหัสมีความยาวอยู่ในช่วง 7–10 หลัก

Test ที่ตรวจ AC3 ได้แก่
- `AC3: student ID with a letter is Digits only` ตรวจกรณี `66a2345` และ `-661234` ต้องได้ `Digits only`
- `AC3: 6 and 11 digits are rejected, 7 and 10 are OK` ตรวจความยาว 6 และ 11 หลักว่าต้องไม่ผ่าน และ 7 กับ 10 หลักว่าผ่าน
- ใน `register_page_test.dart` มี `AC3: student ID errors` ที่ตรวจการแสดงข้อความ Error บนฟอร์ม

ถ้า Requirement เปลี่ยนเป็น “รหัส 8 หลักพอดี” ให้แก้เงื่อนไขความยาวใน `validateStudentId()` เป็น

```dart
if (text.length != 8) return 'Must be 8 digits';
```

และแก้ Unit Test ให้ตรวจว่ารหัส 8 หลักผ่าน ส่วนความยาวอื่นไม่ผ่าน โดยยังคงตรวจว่าเป็นตัวเลขเท่านั้น

## Q2 · Event flow

เมื่อผู้ใช้กดปุ่ม Register จะเกิดการทำงานตามลำดับดังนี้

1. ปุ่มเรียกฟังก์ชัน `_register()` ผ่าน `onPressed: _register`
2. `_register()` เรียก `_formKey.currentState!.validate()` เพื่อให้ Form ตรวจสอบ Validator ของทั้ง 4 ช่อง
3. ถ้าข้อมูลไม่ถูกต้อง ฟังก์ชันจะหยุดด้วย `return` และแสดงข้อความ Error ใต้ช่องที่ไม่ผ่าน โดยไม่แสดง SnackBar และไม่เพิ่มตัวนับ
4. ถ้าข้อมูลถูกต้อง จะอ่านชื่อและรหัสนักศึกษาจาก Controller พร้อมใช้ `trim()` ตัดช่องว่างหัวท้าย
5. เรียก `setState(() => _count++)` เพื่อเพิ่มจำนวนผู้ลงทะเบียนและสั่งให้หน้าจอสร้างใหม่ โดยแสดงค่า `Registered: 1`
6. ใช้ `ScaffoldMessenger.of(context).showSnackBar(...)` แสดงข้อความ `Registered: ชื่อ (รหัสนักศึกษา)`
7. ใช้ `clear()` ล้างข้อมูลใน Controller ทั้ง 4 ตัว

ต้องใส่ `_count++` ไว้ใน `setState()` เพราะ `_count` เป็นข้อมูลที่มีผลต่อหน้าจอ เมื่อค่าเปลี่ยน Flutter จึงต้องได้รับแจ้งให้สร้าง UI ใหม่เพื่อแสดงจำนวนที่อัปเดต ส่วนการแสดง SnackBar เป็นการสั่งแสดง UI ชั่วคราวผ่าน `ScaffoldMessenger` โดยตรง ไม่ได้เปลี่ยนค่าของ State ที่ต้องนำไปสร้างหน้าจอใหม่ จึงไม่จำเป็นต้องอยู่ใน `setState()`

## Q3 · ลำดับการตรวจและค่าขอบ

`validateStudentId()` ตรวจจากค่าว่าง → ตรวจว่าเป็นตัวเลข → ตรวจความยาว เพราะต้องแยกปัญหาทีละประเภท หากไม่มีข้อมูลควรแจ้ง `Required` ก่อน หากมีข้อมูลแต่มีตัวอักษรหรืออักขระอื่นปนควรแจ้ง `Digits only` ก่อนตรวจความยาว และเมื่อเป็นตัวเลขทั้งหมดแล้วจึงตรวจว่าอยู่ในช่วง 7–10 หลักหรือไม่ วิธีนี้ทำให้ผู้ใช้ได้รับข้อความ Error ที่ตรงกับปัญหาก่อน

ค่าที่ใช้ทดสอบมีดังนี้

- **Year:** `0` และ `9` เป็นค่าที่อยู่นอกช่วง 1–8 จึงควรได้ `Must be 1–8` ทั้งคู่ ส่วน `1` และ `8` เป็นค่าขอบเขตที่ถูกต้องและต้องผ่าน
- **Student ID:** `661234` มี 6 หลัก ซึ่งสั้นกว่าขั้นต่ำ 7 หลัก และ `66123456789` มี 11 หลัก ซึ่งยาวกว่าค่าสูงสุด 10 หลัก จึงต้องไม่ผ่าน ส่วนรหัส 7 และ 10 หลักเป็นขอบเขตที่ถูกต้องและต้องผ่าน

## ตารางทดสอบ

ผลจริงด้านล่างอ้างอิงจากการรัน `flutter test` ที่แสดง `All tests passed!` และการทดลองบน Android Emulator ตามภาพที่บันทึกไว้

| ประเภท | input หรือการกระทำ | ผลที่คาดหวัง | ผลจริง |
|---|---|---|---|
| AC1 | ทุกช่องว่าง กด Register | “Required” 4 ช่อง ไม่มี SnackBar | ผ่าน Widget Test: พบ “Required” 4 ช่อง ไม่มี SnackBar และตัวนับเป็น 0 |
| AC2 | Name “  Nok  ” ช่องอื่นถูก | SnackBar “Registered: Nok (6612345)” | ผ่าน Widget Test: ชื่อถูกตัดช่องว่างและ SnackBar แสดง “Registered: Nok (6612345)” |
| AC3 | Student ID “66a2345” | “Digits only” | ผ่าน Test: แสดง “Digits only” |
| AC3 | Student ID “661234” (6 หลัก) | “Must be 7–10 digits” | ผ่าน Test: แสดง “Must be 7–10 digits” |
| AC4 | Email “nok@mail” | “Invalid email” | ผ่าน Test: แสดง “Invalid email” |
| AC5 | Year 0 แล้ว 9 | “Must be 1–8” ทั้งสองค่า | ผ่าน Unit Test: ทั้ง 0 และ 9 ได้ “Must be 1–8” |
| AC5 | Year 1 แล้ว 8 | ผ่าน ไม่มี error | ผ่าน Unit Test: ทั้ง 1 และ 8 ผ่านโดยไม่มี Error |
| AC6 | กรอกถูกทุกช่อง กด Register | SnackBar ช่องว่างหมด “Registered: 1” | ผ่าน Widget Test และทดลองบน Emulator: แสดง SnackBar, ล้างช่องกรอก และตัวนับเป็น 1 |

## การใช้ AI

ใช้ ChatGPT ช่วยอธิบายโจทย์และขั้นตอนของ Lab L3 ช่วยแนะนำและตรวจโค้ด Validator, Form และฟังก์ชัน `_register()` 

---


