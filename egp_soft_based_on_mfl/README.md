# EGP desktop app (main version)

The current EGP analysis app. You choose the pipe size and project on the start screen.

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
   cd egp_soft_based_on_mfl
   py -3.8 -m venv venv
   .\venv\Scripts\python.exe -m pip install --upgrade pip
   .\venv\Scripts\python.exe -m pip install -r requirements.txt
   ```

2. **Create the database.** In MySQL Workbench, open and run [`database/egp12inch.sql`](../database/egp12inch.sql) (8 and 12 inch) and [`database/egp26inch.sql`](../database/egp26inch.sql) (26 inch).

3. **Add your MySQL login**

   ```powershell
   Copy-Item "Components\Configs\mysql_config_credentials.example.json" "Components\Configs\mysql_config_credentials.json"
   notepad "Components\Configs\mysql_config_credentials.json"
   ```

4. **Add the Google keys.** Put `Authorization.json` and `GCS_Auth.json` in `egp_soft_based_on_mfl\utils\`.

The login and key files are ignored by Git. Never commit or email them.

## Run

```powershell
.\venv\Scripts\python.exe main_test.py
```

Run it from inside the `egp_soft_based_on_mfl` folder.

The Pipe Analysis tab also needs the calibration rows for the `dent_calibration` table in `egp12inch`. The SQL file creates that table empty, so ask the project owner for the rows.

## Folders

| Path | Contents |
|---|---|
| `main_test.py` | Start file |
| `main_window/` | Start screen, menus and tab setup |
| `Tabs/` | One folder per tab |
| `Components/Configs/` | Settings for each pipe size |
| `Components/dig/` | Dig sheet reports |
| `backend_data/models_ML/` | Machine learning models |
| `backend_data/data_generated/` | Cached data and charts, created by the app |

`main.py`, `main1.py`, `main (oldest).py`, `main_gui.py` and `extras/` are mostly earlier versions kept for reference. `extras/Defects.py` is still used by the Graph tab.

## Pipe sizes

| Size | Status |
|---|---|
| 8, 12, 26 inch | Have the settings the start screen needs |
| 10, 14, 18 inch | Old config format without `db_mysql`, so they don't open yet |
| 16 inch | Listed in the menu but has no config file |

To add a size, copy `config_12_inch.py` to `config_<size>_inch.py`, change its values, and add the size to `pipe_inch.py`.

## Known issues

See [TEST_REPORT.md](TEST_REPORT.md) for the full test results and the list of things to fix. The main ones:

- BigQuery tables are looked up as `Main_<size>_copy_x<runid>` for every size. Data stored as `Egp_<size>_copy_x<runid>` won't be found.
- The Counter vs Sensor chart shows only the first 10 Hall sensors.
- The Pipe Analysis tab always reads 26 inch, run 1 data.
- `config_8_inch.py` points to the 26 inch BigQuery dataset.
- `rf_width_model.pkl` is an empty placeholder, so machine learning width prediction doesn't work until the real model is added.
- Some features use tables that aren't in the EGP databases: `defect_sensor_hm`, `defect_clock_hm`, `finaldefect`, `bb_new` and `dgps_segment`.

## Common problems

| Message | Fix |
|---|---|
| `MySQL login file not found` | Do setup step 3 |
| `Access denied for user` | The MySQL username or password in that file is wrong |
| `Can't connect to MySQL server` | Start the `MySQL80` service in Windows Services |
| `Unknown database` or `Table ... doesn't exist` | Do setup step 2 |
| `No such file ... Authorization.json` | Do setup step 4 |
