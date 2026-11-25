
import os
import urllib.request
from pathlib import Path

# Get project directory
project_path = Path.cwd()

# Create dataset folder
data_folder = project_path / "data" / "raw"
data_folder.mkdir(parents=True, exist_ok=True)

# Dataset URL
url = "https://raw.githubusercontent.com/IBM/telco-customer-churn-on-icp4d/master/data/Telco-Customer-Churn.csv"

# Destination
file_path = data_folder / "telco_customer_churn.csv"

try:
    print("Downloading dataset...")

    urllib.request.urlretrieve(url, file_path)

    print("Download successful!")
    print("Saved at:", file_path.resolve())
    print("File size:", round(file_path.stat().st_size / 1024, 2), "KB")

except Exception as e:
    print("Download failed:", e)
