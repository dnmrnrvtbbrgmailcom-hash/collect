#!/bin/bash

# โทนสี
RED='\033[1;31m'
GREEN='\033[1;32m'
YELLOW='\033[1;33m'
BLUE='\033[1;34m'
PURPLE='\033[1;35m'
CYAN='\033[1;36m'
WHITE='\033[1;37m'
NC='\033[0m'

# ฟังก์ชันรันคำสั่งตามหมายเลข 1-100
run_tool() {
    echo -e "\n${CYAN}>>> กำลังรันคำสั่งหมายเลข [$1] <<<${NC}\n"
    case $1 in
        # หมวด 1: ระบบและข้อมูลเครื่อง (1-10)
        1) uname -a ;;
        2) uptime -p ;;
        3) df -h ;;
        4) free -h ;;
        5) lscpu | head -n 15 ;;
        6) whoami ;;
        7) id ;;
        8) hostname ;;
        9) date ;;
        10) cal ;;

        # หมวด 2: จัดการไฟล์และโฟลเดอร์ (11-20)
        11) pwd ;;
        12) ls -la ;;
        13) ls -lhS ;;
        14) du -sh * 2>/dev/null ;;
        15) find . -maxdepth 1 -type f | wc -l | awk '{print "จำนวนไฟล์ในโฟลเดอร์นี้: " $1 " ไฟล์"}' ;;
        16) find . -maxdepth 1 -type d | wc -l | awk '{print "จำนวนโฟลเดอร์ย่อย: " $1 " โฟลเดอร์"}' ;;
        17) mkdir -p backup_folder && echo "สร้างโฟลเดอร์ backup_folder สำเร็จ" ;;
        18) touch note_$(date +%Y%m%d).txt && echo "สร้างไฟล์บันทึกประจำวันสำเร็จ" ;;
        19) find . -name "*.tmp" -delete && echo "ลบไฟล์ขยะ .tmp เรียบร้อย" ;;
        20) tree -L 2 2>/dev/null || ls -R ;;

        # หมวด 3: เครือข่ายและอินเทอร์เน็ต (21-30)
        21) curl -s ifconfig.me && echo "" ;;
        22) ifconfig 2>/dev/null || ip addr ;;
        23) ping -c 4 8.8.8.8 ;;
        24) ping -c 4 1.1.1.1 ;;
        25) ping -c 4 google.com ;;
        26) curl -I -s https://google.com | head -n 5 ;;
        27) nslookup google.com 2>/dev/null || host google.com ;;
        28) netstat -tuln 2>/dev/null || ss -tuln ;;
        29) cat /etc/resolv.conf 2>/dev/null || getprop net.dns1 ;;
        30) curl -s "https://wttr.in" ;;

        # หมวด 4: จัดการแพ็กเกจ Termux (31-40)
        31) pkg update -y ;;
        32) pkg upgrade -y ;;
        33) pkg autoclean && pkg clean && echo "ล้างแคชแพ็กเกจเรียบร้อย" ;;
        34) pkg list-installed | head -n 25 ;;
        35) pkg list-installed | wc -l | awk '{print "ติดตั้งแพ็กเกจไปแล้วทั้งหมด: " $1 " รายการ"}' ;;
        36) termux-setup-storage && echo "ขอสิทธิ์เข้าถึงพื้นที่จัดเก็บแล้ว" ;;
        37) pkg install python -y ;;
        38) pkg install git -y ;;
        39) pkg install nodejs -y ;;
        40) pkg install nano vim -y ;;

        # หมวด 5: เครื่องมือพัฒนาและเขียนโค้ด (41-50)
        41) python3 --version 2>/dev/null || echo "ยังไม่ได้ติดตั้ง Python" ;;
        42) node -v 2>/dev/null || echo "ยังไม่ได้ติดตั้ง Node.js" ;;
        43) git --version 2>/dev/null || echo "ยังไม่ได้ติดตั้ง Git" ;;
        44) bash --version | head -n 1 ;;
        45) curl --version | head -n 1 ;;
        46) python3 -c "import uuid; print('UUID4:', uuid.uuid4())" ;;
        47) python3 -c "import secrets; print('Token 32-char:', secrets.token_hex(16))" ;;
        48) echo '{"status": "ok", "version": 3.0}' | python3 -m json.tool ;;
        49) python3 -m http.server 8080 ;;
        50) env | head -n 20 ;;

        # หมวด 6: ข้อความและการเข้ารหัสพื้นฐาน (51-60)
        51) read -p "พิมพ์ข้อความ: " txt && echo "$txt" | base64 ;;
        52) read -p "วาง Base64: " b64 && echo "$b64" | base64 -d && echo "" ;;
        53) read -p "พิมพ์ข้อความ: " txt && echo -n "$txt" | md5sum ;;
        54) read -p "พิมพ์ข้อความ: " txt && echo -n "$txt" | sha256sum ;;
        55) read -p "พิมพ์ข้อความ: " txt && echo "$txt" | tr 'a-z' 'A-Z' ;;
        56) read -p "พิมพ์ข้อความ: " txt && echo "$txt" | tr 'A-Z' 'a-z' ;;
        57) read -p "พิมพ์ข้อความ: " txt && echo "$txt" | rev ;;
        58) read -p "พิมพ์ข้อความ: " txt && echo -n "$txt" | wc -c | awk '{print "จำนวนตัวอักษร: " $1}' ;;
        59) tr -dc 'A-Za-z0-9!@#$%' </dev/urandom | head -c 16 && echo "" ;;
        60) tr -dc '0-9' </dev/urandom | head -c 6 && echo "" ;;

        # หมวด 7: คณิตศาสตร์และการแปลงหน่วย (61-70)
        61) read -p "ใส่โจทย์ (เช่น 25*4+10): " eq && echo "ผลลัพธ์: $((eq))" ;;
        62) python3 -c "import random; print('สุ่มเลข 1-100:', random.randint(1,100))" ;;
        63) python3 -c "import random; print('ทอยลูกเต๋า:', random.randint(1,6))" ;;
        64) python3 -c "import random; print('โยนเหรียญ:', random.choice(['หัว (Heads)', 'ก้อย (Tails)']))" ;;
        65) read -p "องศาเซลเซียส (°C): " c && python3 -c "print('ฟาเรนไฮต์:', ($c * 9/5) + 32, '°F')" ;;
        66) read -p "กิโลเมตร (km): " km && python3 -c "print('ไมล์:', round($km * 0.621371, 2), 'miles')" ;;
        67) read -p "กิโลกรัม (kg): " kg && python3 -c "print('ปอนด์:', round($kg * 2.20462, 2), 'lbs')" ;;
        68) read -p "ขนาดไฟล์ (MB): " mb && python3 -c "print('กิกะไบต์:', round($mb / 1024, 3), 'GB')" ;;
        69) read -p "น้ำหนัก (kg): " w && read -p "ส่วนสูง (cm): " h && python3 -c "bmi=$w/(($h/100)**2); print('ค่า BMI ของคุณ:', round(bmi, 2))" ;;
        70) python3 -c "import math; print('ค่า Pi:', math.pi)" ;;

        # หมวด 8: เวลาและประสิทธิภาพการทำงาน (71-80)
        71) date -u ;;
        72) date +%s ;;
        73) TZ='Asia/Tokyo' date +'เวลาโตเกียว: %H:%M:%S' ;;
        74) TZ='America/New_York' date +'เวลานิวยอร์ก: %H:%M:%S' ;;
        75) TZ='Europe/London' date +'เวลาลอนดอน: %H:%M:%S' ;;
        76) read -p "นับถอยหลังกี่วินาที: " sec && for ((i=sec; i>0; i--)); do echo -ne "เหลือเวลา $i วินาที\r"; sleep 1; done && echo -e "\nหมดเวลา!" ;;
        77) echo "เริ่มจับเวลา (กด Ctrl+C เพื่อหยุด)" && start=$(date +%s) && while true; do echo -ne "ผ่านไป: $(($(date +%s) - start)) วินาที\r"; sleep 1; done ;;
        78) cal -y ;;
        79) date +"วันนี้เป็นวันที่ %j ของปี %Y" ;;
        80) uptime ;;

        # หมวด 9: ข้อมูลความรู้และ API สาธารณะ (81-90)
        81) curl -s "https://wttr.in" ;;
        82) curl -s "https://wttr.in" ;;
        83) curl -s "https://wttr.in" ;;
        84) curl -s "https://adviceslip.com" | python3 -c "import sys, json; print('คำคมวันนี้:', json.load(sys.stdin)['slip']['advice'])" ;;
        85) curl -s "https://appspot.com" | python3 -c "import sys, json; d=json.load(sys.stdin); print(d['setup'], '\n->', d['punchline'])" ;;
        86) curl -s "https://catfact.ninja" | python3 -c "import sys, json; print('เกร็ดความรู้เรื่องแมว:', json.load(sys.stdin)['fact'])" ;;
        87) curl -s "https://kinduff.com" | python3 -c "import sys, json; print('เกร็ดความรู้เรื่องสุนัข:', json.load(sys.stdin)['facts'][0])" ;;
        88) curl -s "https://coindesk.com" 2>/dev/null | grep -o '"rate":"[^"]*"' | head -n 1 || echo "ดึงข้อมูลราคาไม่สำเร็จ" ;;
        89) curl -s "https://jokeapi.dev" | python3 -c "import sys, json; print(json.load(sys.stdin).get('joke',''))" ;;
        90) curl -s "https://ipify.org" && echo "" ;;

        # หมวด 10: ความบันเทิงและกราฟิกในเทอร์มินัล (91-100)
        91) echo -e "${GREEN}  /\_/\  \n ( o.o ) \n  > ^ <  ${NC}" ;;
        92) echo -e "${CYAN}   __   __\n  /  \_/  \\ \n |  ^   ^  |\n  \  \_/  /\n   \_____/ ${NC}" ;;
        93) for i in {1..10}; do echo -e "\033[1;3$((i%7+1))m★★★ COLLECT TOOLKIT V3.0 ★★★\033[0m"; sleep 0.1; done ;;
        94) echo "กำลังจำลอง Matrix (กด Ctrl+C เพื่อหยุด)..." && sleep 1 && tr -c "[:digit:]" " " < /dev/urandom | dd cbs=80 conv=unblock 2>/dev/null | GREP_COLOR="1;32" grep --color "[^ ]" ;;
        95) read -p "พิมพ์ข้อความทำแบนเนอร์: " b && echo -e "${YELLOW}====================================\n   $b\n====================================${NC}" ;;
        96) history | tail -n 15 ;;
        97) alias ;;
        98) echo "ขนาดหน้าจอเทอร์มินัล: $(tput cols) คอลัมน์ x $(tput lines) แถว" ;;
        99) printf '\a' && echo "ส่งสัญญาณเสียง Beep แจ้งเตือนแล้ว!" ;;
        100) echo -e "${GREEN}ขอบคุณที่ใช้งาน COLLECT ULTIMATE V3.0 ครบทั้ง 100 เครื่องมือครับ!${NC}" ;;
        *) echo -e "${RED}[!] กรุณาใส่ตัวเลข 1 ถึง 100 เท่านั้น${NC}" ;;
    esac
    echo ""
    read -p "กด Enter เพื่อกลับหน้าเมนูหลัก..."
}

# ฟังก์ชันแสดงรายการเมนูแยกตามหมวดหมู่
show_category() {
    clear
    echo -e "${BLUE}================================================${NC}"
    case $1 in
        1) echo -e "${YELLOW}[หมวด 1: ระบบและข้อมูลเครื่อง (1-10)]${NC}
 1. ดูข้อมูล Kernel & OS      6. ดูชื่อผู้ใช้ปัจจุบัน (whoami)
 2. ดูเวลาเปิดเครื่อง (Uptime)   7. ดูรหัสสิทธิ์ผู้ใช้ (ID)
 3. เช็กพื้นที่ว่างดิสก์ (df)       8. ดูชื่อโฮสต์ (Hostname)
 4. เช็กแรม (RAM Usage)      9. ดูวันที่และเวลาปัจจุบัน
 5. ดูสเปก CPU               10. ดูปฏิทินเดือนนี้" ;;
        2) echo -e "${YELLOW}[หมวด 2: จัดการไฟล์และโฟลเดอร์ (11-20)]${NC}
 11. ดูตำแหน่งโฟลเดอร์ปัจจุบัน   16. นับจำนวนโฟลเดอร์ย่อย
 12. แสดงไฟล์ทั้งหมด (รวมไฟล์ซ่อน) 17. สร้างโฟลเดอร์ backup_folder
 13. เรียงไฟล์ตามขนาดใหญ่->เล็ก 18. สร้างไฟล์บันทึกประจำวัน (.txt)
 14. เช็กขนาดแต่ละโฟลเดอร์      19. ลบไฟล์ขยะ (.tmp) ในโฟลเดอร์
 15. นับจำนวนไฟล์ในโฟลเดอร์    20. แสดงโครงสร้างโฟลเดอร์ (Tree)" ;;
        3) echo -e "${YELLOW}[หมวด 3: เครือข่ายและอินเทอร์เน็ต (21-30)]${NC}
 21. เช็ก Public IP ของเครื่อง  26. เช็กสถานะเว็บ Google (Header)
 22. ดูค่า IP ภายในเครื่อง        27. ค้นหา DNS (nslookup)
 23. ทดสอบ Ping Google DNS   28. ดูพอร์ตที่เปิดใช้งานในเครื่อง
 24. ทดสอบ Ping Cloudflare   29. ดูค่า DNS Server ปัจจุบัน
 25. ทดสอบความเสถียรเน็ต      30. เช็กสภาพอากาศ กรุงเทพฯ" ;;
        4) echo -e "${YELLOW}[หมวด 4: จัดการแพ็กเกจ Termux (31-40)]${NC}
 31. อัปเดตรายชื่อแพ็กเกจ       36. เชื่อมต่อพื้นที่จัดเก็บมือถือ
 32. อัปเกรดแพ็กเกจทั้งหมด      37. ติดตั้ง Python
 33. ล้างไฟล์แคชแพ็กเกจ        38. ติดตั้ง Git
 34. ดูรายชื่อแพ็กเกจที่ติดตั้งไว้  39. ติดตั้ง Node.js
 35. นับจำนวนแพ็กเกจทั้งหมด    40. ติดตั้งโปรแกรมแก้ไขโค้ด (Nano/Vim)" ;;
        5) echo -e "${YELLOW}[หมวด 5: เครื่องมือพัฒนาและเขียนโค้ด (41-50)]${NC}
 41. เช็กเวอร์ชัน Python         46. สร้างรหัสสุ่ม UUID4
 42. เช็กเวอร์ชัน Node.js        47. สร้าง Token ความปลอดภัย 32 หลัก
 43. เช็กเวอร์ชัน Git            48. จัดรูปแบบโค้ด JSON
 
