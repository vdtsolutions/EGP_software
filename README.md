# EGP Software

Windows desktop tools from VDT Pipeline for analysing EGP pipeline inspection data. They read sensor data from Google BigQuery, show it as line charts and heatmaps, and save welds, pipes and dents in MySQL.

## Which app to use

| Folder | Use it for | Setup |
|---|---|---|
| `egp_soft_based_on_mfl` | **Main app.** New work, several pipe sizes | [Instructions](egp_soft_based_on_mfl/README.md) |
| `Egp_Desktop` | Older 8 inch app | [Instructions](Egp_Desktop/README.md) |
| `Egp_Desktop_12inch` | Older 12 inch app | [Instructions](Egp_Desktop_12inch/README.md) |
| `database` | MySQL table structure for all three | |

Each app has its own `requirements.txt` and should have its own virtual environment.

## Get the code

```powershell
git clone https://github.com/vdtsolutions/EGP_software.git
cd EGP_software
```

Then follow the instructions for the app you need. You'll need Python 3.8, MySQL 8.0 and two Google Cloud key files from the project owner.

## How it works

1. Load a project and mark the welds.
2. Create pipes. The app splits the line between welds.
3. Open a pipe in the charts or heatmap.
4. Box a dent to get its length, width, depth and clock position, which are saved to MySQL.

## Contributing

- Work on a branch and open a pull request into `main`.
- Never commit passwords, Google keys or inspection data. `.gitignore` covers the usual files, but check `git status` before each commit.
- If you add a package, add it to that app's `requirements.txt`.

## Ownership

Owned by VDT Pipeline.
