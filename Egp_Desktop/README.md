# Egp_Desktop (8 inch)

Older standalone EGP app for 8 inch pipelines, using 18 proximity channels. New work happens in [`egp_soft_based_on_mfl`](../egp_soft_based_on_mfl/README.md).

## Requirements

- Windows 10 or 11
- **Python 3.8, 64-bit** ([download](https://www.python.org/downloads/release/python-3810/))
- **MySQL Server 8.0**, running on your PC
- Two Google Cloud key files, from the project owner: `Authorization.json` and `GCS_Auth.json`
- Optional: [wkhtmltopdf](https://wkhtmltopdf.org/downloads.html), only for PDF reports. Install it to `C:\Program Files\wkhtmltopdf`.

## Setup

Run these in PowerShell from the repo root.

1. **Install the Python packages**

   ```powershell
   cd Egp_Desktop
   py -3.8 -m venv venv
   .\venv\Scripts\python.exe -m pip install --upgrade pip
   .\venv\Scripts\python.exe -m pip install -r requirements.txt
   ```

2. **Create the database.** In MySQL Workbench, open and run [`database/egp1.sql`](../database/egp1.sql).

3. **Add your MySQL login**

   ```powershell
   Copy-Item "utils\mysql_credentials.example.json" "utils\mysql_credentials.json"
   notepad "utils\mysql_credentials.json"
   ```

4. **Add the Google keys.** Put `Authorization.json` and `GCS_Auth.json` in `Egp_Desktop\utils\`.

The login and key files are ignored by Git. Never commit or email them.

## Run

```powershell
.\venv\Scripts\python.exe main.py
```

Run it from inside the `Egp_Desktop` folder.

## Settings

`Components/config.py` holds the BigQuery table (now `Egp_processed_data.Egp_1_copy_x26`), the odometer and roll offsets, and the MySQL database name (`egp1`). Edit it to open a different inspection run.

## Common problems

| Message | Fix |
|---|---|
| `MySQL login file not found` | Do setup step 3 |
| `Access denied for user` | The MySQL username or password in that file is wrong |
| `Can't connect to MySQL server` | Start the `MySQL80` service in Windows Services |
| `Unknown database` or `Table ... doesn't exist` | Do setup step 2 |
| `No such file ... Authorization.json` | Do setup step 4 |
