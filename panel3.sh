#!/bin/bash

R='\033[1;31m'; G='\033[1;32m'; Y='\033[1;33m'; C='\033[1;36m'; W='\033[1;37m'; N='\033[0m'

while true; do
    clear
    echo -e "${C}===========================================${N}"
    echo -e "${G}       COLLECT TOOLKIT LITE (30 IN 1)      ${N}"
    echo -e "${C}===========================================${N}"
    echo -e "${Y}[ระบบ & ไฟล์]${N}"
    echo -e " 1. สเปกเครื่อง & OS    6. ตำแหน่งโฟลเดอร์ (pwd)"
    echo -e " 2. เวลาเปิดเครื่อง      7. ดูไฟล์ทั้งหมด (ls -la)"
    echo -e " 3. พื้นที่ว่างดิสก์       8. เช็กขนาดโฟลเดอร์"
    echo -e " 4. เช็กแรม (RAM)       9. สร้างโฟลเดอร์ backup"
    echo -e " 5. วันที่และปฏิทิน      10. ลบไฟล์ขยะ (.tmp)"
    echo -e "${Y}[เน็ต & แพ็กเกจ]${N}"
    echo -e " 11. เช็ก Public IP     16. อัปเดต Termux"
    echo -e " 12. เช็ก IP ในเครื่อง   17. ล้างแคชแพ็กเกจ"
    echo -e " 13. ทดสอบ Ping เน็ต   18. ขอสิทธิ์เข้าถึงพื้นที่เครื่อง"
    echo -e " 14. เช็กพอร์ตที่เปิด      19. ติดตั้ง Python + Git"
    echo -e " 15. เช็กสภาพอากาศ     20. ติดตั้ง Node.js + Nano"
    echo -e "${Y}[เครื่องมือเสริม]${N}"
    echo -e " 21. เข้ารหัส Base64     26. สุ่มเลข 1 - 100"
    echo -e " 22. ถอดรหัส Base64     27. คำนวณค่า BMI"
    echo -e " 23. สุ่มรหัสผ่าน 16 หลัก 28. นับถอยหลัง (วินาที)"
    echo -e " 24. สุ่ม PIN 6 หลัก    29. เปิด Web Server (8080)"
    echo -e " 25. เครื่องคิดเลขด่วน    30. จำลองจอ Matrix"
    echo -e "${C}-------------------------------------------${N}"
    echo -e " ${R}[0] ออกจากโปรแกรม${N}"
    echo -e "${C}===========================================${N}"
    read -p "เลือกหมายเลข (0-30): " op

    echo ""
    case $op in
        1) uname -a ;;
        2) uptime -p ;;
        3) df -h ;;
        4) free -h ;;
        5) date && cal ;;
        6) pwd ;;
        7) ls -la ;;
        8) du -sh * 2>/dev/null ;;
        9) mkdir -p backup && echo "สร้างโฟลเดอร์ backup สำเร็จ" ;;
        10) find . -name "*.tmp" -delete && echo "ลบไฟล์ .tmp เรียบร้อย" ;;
        11) curl -s ifconfig.me && echo "" ;;
        12) ifconfig 2>/dev/null || ip addr ;;
        13) ping -c 4 8.8.8.8 ;;
        14) netstat -tuln 2>/dev/null || ss -tuln ;;
        15) curl -s "https://wttr.in" ;;
        16) pkg update -y && pkg upgrade -y ;;
        17) pkg autoclean && pkg clean && echo "ล้างแคชเรียบร้อย" ;;
        18) termux-setup-storage ;;
        19) pkg install python git -y ;;
        20) pkg install nodejs nano -y ;;
        21) read -p "ข้อความ: " t && echo "$t" | base64 ;;
        22) read -p "Base64: " b && echo "$b" | base64 -d && echo "" ;;
        23) tr -dc 'A-Za-z0-9!@#$%' </dev/urandom | head -c 16 && echo "" ;;
        24) tr -dc '0-9' </dev/urandom | head -c 6 && echo "" ;;
        25) read -p "โจทย์ (เช่น 50*2+10): " eq && echo "ผลลัพธ์: $((eq))" ;;
        26) echo "สุ่มได้เลข: $((RANDOM % 100 + 1))" ;;
        27) read -p "น้ำหนัก(kg): " w && read -p "ส่วนสูง(cm): " h && awk "BEGIN {printf \"BMI: %.2f\n\", $w/(($h/100)^2)}" ;;
        28) read -p "กี่วินาที: " s && for ((i=s; i>0; i--)); do echo -ne "เหลือ $i วิ \r"; sleep 1; done && echo -e "\nหมดเวลา!" ;;
        29) python3 -m http.server 8080 ;;
        30) echo "กด Ctrl+C เพื่อหยุด" && sleep 1 && tr -c "[:digit:]" " " </dev/urandom | dd cbs=80 conv=unblock 2>/dev/null | GREP_COLOR="1;32" grep --color "[^ ]" ;;
        0) echo -e "${G}ออกจากโปรแกรมแล้ว!${N}"; exit 0 ;;
        *) echo -e "${R}[!] กรุณาใส่ตัวเลข 0 - 30 เท่านั้น${N}" ;;
    esac
    echo ""
    read -p "กด Enter เพื่อกลับหน้าเมนู..."
done
