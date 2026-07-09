#Requires AutoHotkey v2.0
#SingleInstance Force

; =========================================================
;  สคริปต์กาวสลับ 2 PC  (ลงไฟล์นี้ "เหมือนกันทั้งสองเครื่อง")
;  Ctrl+Alt+1 -> เครื่องหลัก (ซ้าย / HDMI1)
;  Ctrl+Alt+2 -> เครื่องรอง  (ขวา / HDMI2)
;  หน้าที่: (1) ดันเมาส์ชนขอบให้ Deskflow ย้ายคีย์บอร์ด/เมาส์
;           (2) สั่งจอสลับ HDMI ผ่าน DDC/CI  -> เสียงตามไปเองผ่าน HDMI
; =========================================================

; ---------- ตั้งค่าตรงนี้ ----------
CMM     := A_ScriptDir "\ControlMyMonitor.exe"  ; วาง ControlMyMonitor.exe ไว้โฟลเดอร์เดียวกัน
MONITOR := "Primary"   ; จอเดียว = "Primary" (หลายจอค่อยใส่ชื่อ/serial)
VCP     := 60          ; 0x60 = Input Source (มาตรฐาน DDC/CI)
HDMI1   := 17          ; << ค่า input ของ PC1 — แก้ให้ตรงจอคุณ (ดูวิธีหาในคู่มือ)
HDMI2   := 18          ; << ค่า input ของ PC2 — แก้ให้ตรงจอคุณ
; -----------------------------------

SwitchTo(edgeX, inputVal) {
    ; ponytail: ใช้ "ดันเมาส์ชนขอบ" เป็นตัวสั่ง Deskflow เพราะ Deskflow ไม่กินอีเวนต์เมาส์
    ; (hotkey ของ Deskflow จะกินคีย์จน AHK ไม่เห็น). ถ้าไม่แม่นค่อยเพิ่มจำนวน MouseMove
    y := A_ScreenHeight // 2
    MouseMove(edgeX = 0 ? 40 : A_ScreenWidth - 40, y, 0)  ; ขยับเข้าใกล้ขอบ
    Sleep 20
    MouseMove(edgeX, y, 0)                                  ; ชนขอบ -> ข้ามจอ
    Sleep 20
    MouseMove(edgeX, y, 0)
    ; สลับอินพุตจอ (เสียงวิ่งตาม HDMI ไปที่จอ -> ลำโพง เอง)
    ; ยิงตรงฟอร์แมต:  ControlMyMonitor.exe /SetValue Primary 60 <17|18>
    Run(Format('"{1}" /SetValue {2} {3} {4}', CMM, MONITOR, VCP, inputVal))
}

^!1::SwitchTo(0, HDMI1)                 ; ไปเครื่องหลัก
^!2::SwitchTo(A_ScreenWidth - 1, HDMI2) ; ไปเครื่องรอง
