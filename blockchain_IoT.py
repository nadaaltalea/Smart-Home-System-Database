import mysql.connector
import hashlib
import datetime

# بيانات المستخدم
user_email = "nada@example.com"
user_password = "MySecurePassword"

# دالة تولد تجزئة SHA-256
def generate_block_hash(email, password, previous_hash="0"):
    data = email + password + previous_hash + str(datetime.datetime.now())
    block_hash = hashlib.sha256(data.encode()).hexdigest()
    return block_hash

# إنشاء أول block (Genesis block)
genesis_hash = generate_block_hash(user_email, user_password)

# إنشاء block جديد يمثل مستخدم ثاني مثلاً
next_user_email = "sara@example.com"
next_user_password = "SaraStrongPass"
next_hash = generate_block_hash(next_user_email, next_user_password, genesis_hash)

# عرض النتائج
print("Genesis Block Hash:", genesis_hash)
print("Next Block Hash:", next_hash)
