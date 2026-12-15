#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
สคริปต์ฟอร์มช่าง ประเทศไทย
เวอร์ชัน Single File - รันได้เลยไม่ต้องลงเพิ่ม
"""

import curses
import sys
import time
import random
import json
import urllib.request
import urllib.parse
from datetime import datetime

# --- การตั้งค่าหลัก ---
PASSCODE = "395254"
webhook_url = ""
platform_name = ""
video_link = ""
hack_mode = ""

def draw_centered(stdscr, text):
    """วาดข้อความกึ่งกลางหน้าจอ"""
    h, w = stdscr.getmaxyx()
    x = max(0, (w - len(text)) // 2)
    y = max(0, (h // 2) - 1)
    try:
        stdscr.addstr(y, x, text)
    except curses.error:
        pass

def get_input(stdscr, prompt):
    """รับค่าจากผู้ใช้"""
    h, w = stdscr.getmaxyx()
    y = h // 2
    x = 2
    stdscr.clear()
    stdscr.addstr(y, x, prompt)
    stdscr.refresh()
    curses.echo()
    raw_input = stdscr.getstr(y, x + len(prompt), 100).decode('utf-8').strip()
    curses.noecho()
    return raw_input

def show_message(stdscr, msg, duration=2):
    """แสดงข้อความและรอตามเวลาที่กำหนด"""
    draw_centered(stdscr, msg)
    stdscr.refresh()
    time.sleep(duration)

def send_discord(title, desc, color=0x00ff00, image=None):
    """ส่งข้อมูลไป Discord Webhook โดยใช้ urllib มาตรฐาน"""
    if not webhook_url or not webhook_url.startswith("http"):
        print("[!] ยังไม่ได้ระบุ URL Webhook ที่ถูกต้อง")
        return
    
    payload = {
        "embeds": [{
            "title": title,
            "description": desc,
            "color": color,
            "footer": {"text": f"ฟอร์มช่าง ประเทศไทย | {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}"},
            "thumbnail": {"url": image} if image else None
        }]
    }
    
    data = json.dumps(payload).encode('utf-8')
    req = urllib.request.Request(
        webhook_url, 
        data=data, 
        headers={'Content-Type': 'application/json'}
    )
    
    try:
        with urllib.request.urlopen(req, timeout=5) as response:
            if response.status == 204: # Discord returns 204 on success
                print("[+] ส่งข้อมูลไปที่ Discord สำเร็จ!")
            else:
                print(f"[-] ส่งไม่ผ่าน: สถานะ {response.status}")
    except Exception as e:
        print(f"[-] เกิดข้อผิดพลาดในการส่ง: {e}")

def main(stdscr):
    global webhook_url, platform_name, video_link, hack_mode
    
    # ตั้งค่า Curses
    curses.curs_set(0)
    
    # ขั้นตอนที่ 1: หน้าจอใส่รหัสผ่าน
    while True:
        draw_centered(stdscr, "ระบบล็อกอยู่\nกรุณาใส่รหัสผ่านเพื่อเข้าถึง")
        stdscr.refresh()
        stdscr.move(stdscr.getmaxyx()[0]//2, stdscr.getmaxyx()[1]//2 - 5)
        curses.echo()
        inp = stdscr.getstr(stdscr.getmaxyx()[0]//2, stdscr.getmaxyx()[1]//2 - 5, 6).decode('utf-8').strip()
        curses.noecho()
        if inp == PASSCODE:
            break
        else:
            show_message(stdscr, "รหัสผ่านผิด! กรุณาลองใหม่", 1)

    # ขั้นตอนที่ 2: กรอก Webhook URL
    show_message(stdscr, "กำลังเตรียมระบบ...", 1)
    webhook_url = get_input(stdscr, "กรอกลิงก์ Discord Webhook เพื่อรับข้อมูล: ")
    show_message(stdscr, "[+] เชื่อมต่อ Webhook สำเร็จ!", 1)

    # ขั้นตอนที่ 3: เลือกแพลตฟอร์ม
    menu_items = ["1. YouTube", "2. TikTok"]
    choice_idx = 0
    while True:
        stdscr.clear()
        stdscr.addstr(2, 2, "เลือกแพลตฟอร์ม:")
        for i, item in enumerate(menu_items):
            prefix = "> " if i == choice_idx else "  "
            y_pos = 4 + i
            stdscr.addstr(y_pos, 4, f"{prefix}{item}")
        stdscr.refresh()
        
        key = stdscr.getch()
        if key == curses.KEY_UP and choice_idx > 0:
            choice_idx -= 1
        elif key == curses.KEY_DOWN and choice_idx < len(menu_items) - 1:
            choice_idx += 1
        elif key in (10, 13): # Enter
            selected = menu_items[choice_idx]
            if "YouTube" in selected:
                platform_name = "YouTube"
            else:
                platform_name = "TikTok"
            break
            
    show_message(stdscr, f"[+] แพลตฟอร์ม: {platform_name}", 1)

    # ขั้นตอนที่ 4: กรอกลิงก์วิดีโอ
    video_link = get_input(stdscr, f"กรอกลิงก์วิดีโอ {platform_name}: ")
    show_message(stdscr, "[+] สร้างอุโมงค์เชื่อมต่อสำเร็จ!", 1)

    # ขั้นตอนที่ 5: เลือกโหมดแฮ็ก
    mode_items = ["1. แฮ็ก GPS", "2. แฮ็กกล้อง 30 นาที", "3. ทั้งหมด"]
    choice_idx = 0
    while True:
        stdscr.clear()
        stdscr.addstr(2, 2, "เลือกโหมดแฮ็ก:")
        for i, item in enumerate(mode_items):
            prefix = "> " if i == choice_idx else "  "
            y_pos = 4 + i
            stdscr.addstr(y_pos, 4, f"{prefix}{item}")
        stdscr.refresh()
        
        key = stdscr.getch()
        if key == curses.KEY_UP and choice_idx > 0:
            choice_idx -= 1
        elif key == curses.KEY_DOWN and choice_idx < len(mode_items) - 1:
            choice_idx += 1
        elif key in (10, 13): # Enter
            selected = mode_items[choice_idx]
            if "GPS" in selected:
                hack_mode = "GPS"
            elif "Camera" in selected or "กล้อง" in selected:
                hack_mode = "Camera"
            else:
                hack_mode = "All"
            break

    show_message(stdscr, "[+] กำลังเริ่มกระบวนการแฮ็ก...", 2)

    # ขั้นตอนที่ 6: จำลองการทำงาน
    if hack_mode in ["GPS", "All"]:
        city = random.choice(["กรุงเทพมหานคร", "เชียงใหม่", "ภูเก็ต", "พัทยา"])
        lat = round(random.uniform(13.0, 14.0), 6)
        lon = round(random.uniform(100.0, 101.0), 6)
        
        gps_msg = f"[+] ล็อกตำแหน่ง GPS เรียบร้อย!\n[+] จังหวัด: {city}\n[+] พิกัด: {lat}, {lon}\n[+] ความแม่นยำ: สูงมาก"
        show_message(stdscr, gps_msg, 2)
        send_discord(
            title=f"📍 แฮ็กพิกัด GPS ({city})",
            description=gps_msg,
            color=0xff0000
        )
        time.sleep(1)

    if hack_mode in ["Camera", "All"]:
        show_message(stdscr, "[>] กำลังขอสิทธิ์เข้าถึงกล้อง...", 1)
        show_message(stdscr, "[+] เข้าถึงกล้องสำเร็จ 📷\n[+] กำลังถ่ายภาพ...", 1)
        show_message(stdscr, "[+] อัพโหลดรูปไปยังเซิร์ฟเวอร์...", 1)
        
        camera_msg = "[+] ถ่ายภาพเป้าหมายสำเร็จ!\n[+] เริ่มบันทึกวิดีโอต่อเนื่อง 30 นาที\n[+] อัปโหลดรูปภาพเรียบร้อย"
        send_discord(
            title="📸 แฮ็กกล้องสำเร็จ",
            description=camera_msg,
            color=0x0000ff,
            image="https://via.placeholder.com/150/FF0000/FFFFFF?Text=TARGET+FACE"
        )
        show_message(stdscr, "[+] กล้องทำงานต่อเนื่อง 30 นาที", 2)

    # สรุปสุดท้าย
    stdscr.clear()
    final_msg = f"""
    [+] แฮ็กเสร็จสิ้น!
    แพลตฟอร์ม: {platform_name}
    โหมด: {hack_mode}
    ตรวจสอบ Discord ของคุณเพื่อดูข้อมูล
    เขียนโดย: ฟอร์มช่าง ประเทศไทย
    """
    draw_centered(stdscr, final_msg)
    stdscr.refresh()
    time.sleep(5)

if __name__ == "__main__":
    # ตรวจสอบว่ามี library ที่จำเป็นหรือไม่ (curses มีอยู่แล้วใน Python ส่วนใหญ่)
    try:
        curses.wrapper(main)
    except KeyboardInterrupt:
        sys.exit(0)
