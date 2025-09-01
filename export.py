import csv
import smtplib
from email.mime.text import MIMEText

def save_to_csv(data, filename="grades.csv"):
    with open(filename, mode="a", newline="") as file:
        writer = csv.writer(file)
        writer.writerow([data.get("score"), data.get("grade"), data.get("feedback")])

def send_email(to_email, subject, body, from_email, password):
    msg = MIMEText(body)
    msg["Subject"] = subject
    msg["From"] = from_email
    msg["To"] = to_email

    with smtplib.SMTP_SSL("smtp.gmail.com", 465) as server:
        server.login(from_email, password)
        server.sendmail(from_email, to_email, msg.as_string())

