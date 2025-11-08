import mysql.connector
import random
import time
from datetime import datetime

# connect to DB
db = mysql.connector.connect(
    host="localhost",       
    user="root",         
    password="12345678", 
    database="smart_home_system"
)

cursor = db.cursor()

# نحاكي حساس درجة حرارة
def simulate_temperature_sensor(device_id):
    while True:
        temperature = round(random.uniform(20.0, 30.0), 2)  # يولد رقم بين 20 و30
        now = datetime.now().strftime('%Y-%m-%d %H:%M:%S')

        # إدخال القراءة الجديدة في قاعدة البيانات
        sql = "INSERT INTO Reading (device_id, timestamp, value, unit) VALUES (%s, %s, %s, %s)"
        data = (device_id, now, temperature, "C")
        cursor.execute(sql, data)
        db.commit()

        print(f"[{now}] New reading: {temperature}°C inserted for Device ID {device_id}")
        time.sleep(5)  # ينتظر 5 ثواني قبل إرسال قراءة جديدة

# تشغيل المحاكاة للجهاز رقم 1
simulate_temperature_sensor(1)
