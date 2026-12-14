#!/bin/bash

# ตั้งค่ารหัสผ่านเข้าใช้งาน (เปลี่ยนได้ตามใจชอบ)
PASSWORD="1234"

# โทนสีใหม่ (แดง-เหลือง-เขียว-ฟ้า)
RED='\033[1;31m'
YELLOW='\033[1;33m'
GREEN='\033[1;32m'
CYAN='\033[1;36m'
BLUE='\033[1;34m'
WHITE='\033[1;37m'
NC='\033[0m'

# ฟังก์ชันแถบโหลดอนิเมชัน
loading_bar() {
    echo -ne "${CYAN}กำลังโหลดระบบ: ["
    for i in {1..20}; do
        echo -ne "${GREEN}#"
        sleep 0.04
    done
    echo -e "${CYAN}] 100%${NC}"
    sleep 0.3
}

# หน้าจอล็อกอินใส่รหัสผ่าน
clear
echo -e "${RED}========================================${NC}"
echo -e "${YELLOW}       🔒 ระบบล็อกอิน COLLECT V2.0       ${NC}"
echo -e "${RED}========================================${NC}"
read -sp "🔑 กรุณาใส่รหัสผ่าน (ค่าเริ่มต้น 1234): " input_pass
echo ""

if [ "$input_pass" != "$PASSWORD" ]; then
    echo -e "\n${RED}[✘] รหัสผ่านไม่ถูกต้อง! ปฏิเสธการเข้าถึง${NC}"
    exit 1
fi

echo -e "\n${GREEN}[✔] รหัสผ่านถูกต้อง! ยินดีต้อนรับครับ${NC}"
loading_bar

# แบนเนอร์หลัก
show_banner() {
    clear
    echo -e "${BLUE}┏━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┓${NC}"
    echo -e "${BLUE}┃${YELLOW}      🚀 COLLECT PRO TOOLKIT V2.0     ${BLUE}┃${NC}"
    echo -e "${BLUE}┗━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┛${NC}"
    echo -e "${WHITE}  🕒 เวลา: $(date '+%H:%M:%S') | 📅 $(date '+%d/%m/%Y')${NC}"
    echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
}

# ลูปเมนูหลัก
while true; do
    show_banner
    echo -e "${GREEN}[1]${WHITE} เชื่อมต่อพื้นที่จัดเก็บมือถือ (Storage Setup)${NC}"
    echo -e "${GREEN}[2]${WHITE} เช็กสเปกเครื่อง & สถานะแบตเตอรี่ (Device Info)${NC}"
    echo -e "${GREEN}[3]${WHITE} ทดสอบความเร็วอินเทอร์เน็ต (Speedtest)${NC}"
    echo -e "${GREEN}[4]${WHITE} อัปเดตแพ็กเกจทั้งหมดใน Termux (Full Update)${NC}"
    echo -e "${GREEN}[5]${WHITE} ดูรายการไฟล์ในโฟลเดอร์ปัจจุบัน (List Files)${NC}"
    echo -e "${RED}[0]${WHITE} ออกจากระบบ${NC}"
    echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    read -p "⚡ เลือกคำสั่ง [0-5]: " choice

    case $choice in
        1)
            echo -e "\n${YELLOW}[+] กำลังขอสิทธิ์เข้าถึงโฟลเดอร์ในเครื่อง...${NC}"
            termux-setup-storage
            echo -e "${GREEN}[✔] เรียบร้อย! (หากมีหน้าต่างเด้งให้กด อนุญาต/Allow)${NC}"
            read -p "กด Enter เพื่อกลับหน้าเมนู..."
            ;;
        2)
            echo -e "\n${CYAN}[*] ข้อมูลระบบปฏิบัติการ:${NC}"
            uname -o -m -r
            echo -e "\n${CYAN}[*] พื้นที่ว่างในเครื่อง:${NC}"
            df -h /data | awk 'NR==2 {print "ทั้งหมด: " $2 " | ใช้ไป: " $3 " | เหลือว่าง: " $4}'
            read -p "กด Enter เพื่อกลับหน้าเมนู..."
            ;;
        3)
            echo -e "\n${YELLOW}[+] กำลังเตรียมเครื่องมือทดสอบความเร็วเน็ต...${NC}"
            if ! command -v speedtest-cli &> /dev/null; then
                pkg install python -y && pip install speedtest-cli
            fi
            echo -e "${CYAN}[*] กำลังวัดความเร็ว (รอสักครู่)...${NC}"
            speedtest-cli --simple
            read -p "กด Enter เพื่อกลับหน้าเมนู..."
            ;;
        4)
            echo -e "\n${YELLOW}[+] กำลังอัปเดตระบบ Termux ทั้งหมด...${NC}"
            pkg update -y && pkg upgrade -y
            echo -e "${GREEN}[✔] อัปเดตเสร็จสมบูรณ์!${NC}"
            read -p "กด Enter เพื่อกลับหน้าเมนู..."
            ;;
        5)
            echo -e "\n${CYAN}[*] รายการไฟล์ในโฟลเดอร์นี้ ($(pwd)):${NC}"
            ls -lh --color=auto
            read -p "กด Enter เพื่อกลับหน้าเมนู..."
            ;;
        0)
            echo -e "\n${YELLOW}ออกจากระบบเรียบร้อย ขอบคุณที่ใช้งานครับ! 👋${NC}"
            exit 0
            ;;
        *)
            echo -e "\n${RED}[!] ไม่มีตัวเลือกนี้ครับ กรุณาพิมพ์เลข 0-5${NC}"
            sleep 1.2
            ;;
    esac
done
