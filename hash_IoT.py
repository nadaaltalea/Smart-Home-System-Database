import mysql.connector
import random
import time
from datetime import datetime
import hashlib

def generate_blockchain_hash(data):
    return hashlib.sha256(data.encode()).hexdigest()

user_email = "nada@example.com"
user_password = "MySecurePassword"

# توليد تجزئة تمثّل block
credential_hash = generate_blockchain_hash(user_email + user_password)

print("Blockchain Credential Hash:", credential_hash)
