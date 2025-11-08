import mysql.connector, random, time
from datetime import datetime

db = mysql.connector.connect(
    host="localhost",
    user="root",
    password="12345678",
    database="smart_home_system"
)
cursor = db.cursor()

users = ["Nada", "Sara", "Ali"]
device_id = 6  # رقم الجهاز الجديد RFID

while True:
    name = random.choice(users)
    now = datetime.now().strftime('%Y-%m-%d %H:%M:%S')
    action = random.choice(["Entered", "Exited"])
    
    sql = "INSERT INTO Alert (device_id, timestamp, level, message) VALUES (%s, %s, %s, %s)"
    data = (device_id, now, "Info", f"RFID detected: {name} {action} the house.")
    cursor.execute(sql, data)
    db.commit()

    print(f"[{now}] RFID detected: {name} {action}")
    time.sleep(10)
