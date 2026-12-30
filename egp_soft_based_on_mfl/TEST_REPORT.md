# Test report: egp_soft_based_on_mfl

Tested on 30 December 2026, on branch `repo-setup` (commit `1d7b52d`), Windows 10, Python 3.8. **No code was changed.** This file lists what works and what needs fixing.

## Summary

- Works: start screen, opening projects, loading weld and pipe tables, Counter vs Sensor chart, most Graph plots, DB Maintainance export and import.
- **No pipe size works from start to finish.** 12 inch gets furthest, but its Heatmap and Absolute vs Orientation tabs always fail.
- **Fix first:** wrong results shown as real ones (issues 1 to 4), then data loss (5 and 6), then freezes and silent failures (7 and 8).

| Priority | Meaning | Issues |
|---|---|---|
| Critical | Wrong results, data loss, or the app freezes | 1 to 8 |
| High | A main feature doesn't work | 9 to 20 |
| Medium | Part of a feature is wrong or missing | 21 to 34 |

## How it was tested

The real `main_test.py` was started and its buttons, menus and dropdowns were triggered by a script. All database connections went to temporary copies, so delete and truncate could be used safely. Checksums confirmed the real tables did not change. BigQuery was only read.

- 12 inch was tested as a user would use it.
- 26 inch was also run with its table name forced to `Egp_26_copy_x1`, because the app can't find its table (issue 9). Results from this are marked **26 (forced)**.
- The Pipetally file was made up for the test, because the sample in `backend_data/` is empty.
- Dragging a box on a chart was tested by calling the code that runs after the drag.

## Critical

| # | Problem | Where | Fix idea |
|---|---|---|---|
| 1 | **Generate Dig always opens the same defect.** The distance is fixed at `240.456`. Defects at 5 m and 8000 m both opened the sheet for 235.64 m, the row closest to the fixed value. (Hidden for now by issue 12.) | `Tabs/TAB_7_heatmap/continue_heatmap_tab.py:359` | Pass `self.selected_abs_distance` |
| 2 | **The Temperature graph shows made-up data.** If the Pipetally has no `Temperature (°C)` column, it draws random values around 50 to 55 °C, different on each click, with no warning. | `extras/Defects.py:629-636` | Show "no temperature data" instead |
| 3 | **Pipe Analysis can show another pipe's data.** Saved files are named only by weld number. In a 12 inch project, weld 2 loaded saved 26 inch data (index 17660 to 28041, while the weld is 2 to 4916). The tab also always reads the 26 inch table and lists welds from every project. | `Tabs/TAB_9_dent_analysis/modular_maker/gcp.py` (top), `toolbar.py:113`, `workers.py` | Use the open project's settings; put size and run in the file name |
| 4 | **Add Weld and Distance use the wrong database and table.** They use the old `mfldesktop` database and `Main_8_copy_x58`, whatever project is open. Here both failed with "list index out of range". For a run number that exists in the old data, Add Weld would save there. | `main_window/widgets/menubar/view_menu/addweld.py:73`, `file_menu/distance.py` | Use `self.config` of the open project |
| 5 | **Truncate deletes a whole table with no confirmation.** One click emptied `welds`, then `projectdetail`. | `main_window/widgets/menubar/tool_menu/db_maintainence.py:419` | Ask first, and require typing the table name |
| 6 | **Create Pipe adds duplicates each time.** Two clicks took welds from 2 to 6 and pipes from 3 to 9. | `main_window/widgets/menubar/view_menu/createpipe.py` | Check for, or replace, that run's existing rows |
| 7 | **An error in a background step freezes or crashes the app.** The error handler opens a window from the wrong thread. The app froze with the normal Windows display and crashed in headless mode. Issues 9, 10, 11 and 26 trigger this. | `main_test.py` (`global_exception_hook`), all `*worker*.py` files | Catch errors in each worker and send them to the main window |
| 8 | **Many pop-up messages never appear.** `warning_msg` and `info_msg` in the 8, 12 and 26 inch configs fail silently because `msg` is never created. Users don't see "No record found", "Some fields are empty", "Form update failed" or "updated successfully". | `Components/Configs/config_12_inch.py:205-217`, same in 8 and 26 | Use the versions in `config_universal.py`, which work |

## High

| # | Problem | Where | Fix idea |
|---|---|---|---|
| 9 | **8 and 26 inch can't load any sensor data.** The app looks for `Main_<size>_copy_x<run>`, which doesn't exist for them. | `main_window/widgets/screen_1.py:585` | Store the table name for each project |
| 10 | **12 inch Heatmap and Absolute vs Orientation always fail:** "Expected axis has 20 elements, new values have 24". 20 sensors give 36 minute steps, and the clock labels only suit sensor counts that divide evenly into each hour. | `Tabs/TAB_7_heatmap/widgets/heatmap_generator/utils/utils.py:471`, `Tabs/TAB_5_Line_plot_abs_vs_ori/widgets/fetch_from_gcp.py:108`, and other places using `np.arange(0, 60, minute)` | Build exactly one label per sensor across 720 minutes |
| 11 | **12 inch Pipe Visualization stays on "Loading".** `dent_clock_hm` in `egp12inch` lacks columns such as `defect_type`. | `Tabs/TAB_6_Pipe_visualization/widgets/tab_6_loader_worker.py:229` | Give `egp12inch` the same table layout as `egp26inch` |
| 12 | **Generate Dig fails before opening:** `projectdetail` has no `Pipeline_section` column. | `Components/dig/digsheet_abs.py:1907` | Add the column |
| 13 | **The first heatmap analysis can't finish.** The model path contains `egp_soft_based_on_mfl` twice, and `rf_width_model.pkl` is a 0 byte file. | `model_location` in `config_26_inch.py:129`, `config_12_inch.py:130`, `config_8_inch.py:130` | Correct the path and add the real model |
| 14 | **Pipe Analysis > Analyse fails without saved data.** The key path is `/egp_soft_based_on_mfl/utils/Authorization.json`. | `Tabs/TAB_9_dent_analysis/modular_maker/gcp.py:98` | Use `APP_ROOT`, as line 25 does |
| 15 | **Pipe Analysis is blank after Home and reopening a project.** | `main_window/frontend.py:91` | Reset `_dent_loaded` when the tabs are rebuilt |
| 16 | **Delete Row deletes from the wrong table and doesn't work.** It targets `defect_sensor_hm`, not `dent_clock_hm`. In Heatmap it does nothing and shows no error. | `Tabs/TAB_7_heatmap/widgets/helper_func.py:201`, `Tabs/TAB_6_Pipe_visualization/widgets/helper_func.py:505` | Delete from `dent_clock_hm`; show errors |
| 17 | **New dents get no ID.** `dent_clock_hm.id` in `egp26inch` isn't auto-increment, so new rows have an empty ID and can't be drawn, opened or deleted. | `database/egp26inch.sql` | Make `id` an auto-increment primary key |
| 18 | **Create Weld and Pipe does nothing.** It stops at `KeyError: 'F25H1'` and hides the error. It also uses the old database. | `extras/weld_update.py:275`, `Tabs/TAB_3_Data_table/widgets/create_weld.py` | Use the open project's settings; show errors |
| 19 | **Several buttons need tables that don't exist:** Mark Lat Long (`dgps_segment`), Mark Feature (`anomalies`), Fetch Defect List and Final Dent (`defect_sensor_hm`), and Pipe Visualization Next, Previous and drawing (`defect_clock_hm`). | Database, or the queries | Decide which tables to keep, then update both |
| 20 | **10, 14, 16 and 18 inch don't open.** 10, 14 and 18 have no `db_mysql`; 16 has no config file. The project list also keeps showing the previous size's projects. | `Components/Configs/`, `screen_1.py:605` | Add the settings, or remove these sizes from the list |

## Medium

| # | Problem | Where |
|---|---|---|
| 21 | Distance start value is subtracted twice, so Counter vs Sensor distances are too low by `oddo1` (1.03 m on 26 inch). Pipe Visualization shows a different distance after Next or Previous. 12 inch is unaffected because its value is 0. | `Tabs/TAB_4_Line_plot/widgets/helper_functions.py:30,82`; `Tabs/TAB_6_Pipe_visualization/widgets/Analysis_btn.py:51` |
| 22 | The 26 inch table `Egp_26_copy_x1` has odometer = 1 in all 90,000 rows, so distances and lengths are meaningless. `Main_26_copy_1` has no `index` column, so the app can't use it either. **This is a data problem.** | BigQuery |
| 23 | The 483 saved 26 inch dents belong to run 26, which isn't in the project list, so they never show. Only 218 are at different places; the rest look like repeats. | `egp26inch.dent_clock_hm` |
| 24 | The first weld is never listed (`id > 1`). 12 inch shows 1 of 2 welds. | `Tabs/TAB_3_Data_table/tab_ShowData.py:67` |
| 25 | Each click on Fetch Weld adds the same welds to the dropdowns again. | `tab_ShowData.py:92-95` |
| 26 | Tabs unlock even when there are no welds or pipes. Line Chart then hangs. | `tab_ShowData.py` |
| 27 | Loading windows have no Cancel or Close button (it is commented out). Only Heatmap can be cancelled. | `utils/loaderdialog/loader_dialog.py:72` |
| 28 | Counter vs Sensor draws only 10 sensors, out of 20 (12 inch) or 48 (26 inch). | `helper_functions.py:39` |
| 29 | Right-click > Delete Row never opens. The menu code is missing its position value, and in Heatmap the menu is not switched on. | `tab_visualize.py:223`, `continue_heatmap_tab.py:350` |
| 30 | Heatmap: double-clicking a dent fails (`Unknown column 'depth'`), and drawing a dent fails (`Unknown column 'Feature_type'`). | `Tabs/TAB_7_heatmap/widgets/helper_func.py:438`, `:903` onwards |
| 31 | Dragging a box from right to left gives "list index out of range" in Weld Selection and Mark Feature. | `Tabs/TAB_2_weld_selection/widgets/helper_func.py:59`, `feature_btn.py:46` |
| 32 | A project can be created with an empty name. An apostrophe in Pipeline Detail (for example `O'Brien`) makes Update fail, because the SQL is built from raw text. | `create_project.py`, `Tabs/TAB_1_update_form/widgets/update_form.py:186` |
| 33 | Load Pipetally accepts `.csv` and empty files, but the Graph tab reads only Excel and fails with no message. | `Tabs/TAB_8_graphs/widgets/graph_app_gui.py:306` |
| 34 | 8 inch uses the 12 inch database, so it lists the 12 inch project. | `Components/Configs/config_8_inch.py:36` |

Smaller things:

- Search and Help menus are empty.
- The toolbar in Absolute vs Orientation controls a hidden chart.
- Generate Report (Pipe Visualization) and the sensitivity boxes exist in code but aren't on screen. Generate Report also fails when called.
- Empty input in Add Weld or Distance shows a raw Python error.
- Generate Dig without a Pipetally shows a raw Python error.
- Dig sheet icons and logo don't load.
- Save Graph does nothing after Velocity or Magnetization.
- Final Dent closes the database connection when it finishes (`final_defect.py:21`), so later actions would fail. Seen in code only.

## Results for each control

### Start screen

| Control | Result |
|---|---|
| Size list | Pass for 8, 12, 26. Fail for 10, 14, 16, 18 (20) |
| Create Project | Pass, including the duplicate name check. Accepts an empty name (32) |
| Project list, Apply & Load, Reset, Home (Yes and Cancel) | Pass |
| Clicking a locked tab | Pass, shows the correct message |

### Tabs

| Tab | Control | Result |
|---|---|---|
| Pipeline Detail | Update | Saves, but shows no message (8). Fails with an apostrophe (32) |
| Weld Selection | Range check, chart, toolbar, drag to save weld | Pass. Right-to-left drag fails (31). An empty range gives no message |
| Data Table | Fetch Weld | Partly: first weld missing (24), repeats (25) |
| | Fetch Pipe | Pass |
| | Fetch Defect List | Fail, no message (19) |
| | Create Weld and Pipe | Fail, no message (18) |
| Counter vs Sensor | Line Chart, Next, Previous, Reset, toolbar, drag | Pass with 10 sensors (28). Next and Previous tested on 26 (forced) |
| | Mark Lat Long, Mark Feature | Fail (19) |
| Absolute vs Orientation | Line Chart 2, Next, Previous | 12 inch: fail (10). 26 (forced): pass |
| Pipe Analysis | Load Pipe Id, weld list, zoom, drag, Reset | Pass. Reset doesn't reset zoom |
| | Analyse | Fail without saved data (14). With saved data it can be the wrong pipe (3) |
| Pipe Visualization | Analysis | 12 inch: draws the chart, then hangs (11). 26 (forced): pass |
| | Next, Previous | Chart changes, then fails (19) |
| | Box_selection, double-click, right-click, drawing | Fail (19, 29) |
| | Reset | Pass |
| Heatmap | Analysis heatmap, first run | 12 inch: fail (10). 26 (forced): stops at the model step (13) |
| | Analysis heatmap, saved data | 26 (forced): pass |
| | Cancel during analysis | Pass |
| | Dent Selection | Fail when dents have no ID (17) |
| | Double-click, right-click, Delete Row, drawing | Fail (16, 29, 30) |
| | Click a row, Reset, Export Sheet | Pass |
| | Next | Starts the next weld; not finished after 30 s |
| | Generate Dig | Fail (12, then 1) |
| Graph | Defects, ERF, Psafe, Orientation, Depth | Pass |
| | Velocity, Magnetization | Pass on 12 inch |
| | Temperature | Made-up data when the column is missing (2) |
| | Sensor Loss | Needs a `Sensor %` column; otherwise shows an unclear error |
| | Save Graph | Pass for ERF and Depth. Nothing happens for Magnetization |

### Menus

| Menu | Result |
|---|---|
| File > Create Project, Exit > No | Pass |
| File > Load Pipetally | Pass for Excel. CSV fails later (33) |
| View > Add Weld, Distance | Fail (4) |
| View > Create Pipe | Runs, but makes duplicates (6) |
| View > Final Dent | Fail (19) |
| Tools > DB Maintainance | Export, import, wrong-file check, status and Close pass. Truncate has no confirmation (5) |
| Tools > XYZ Mapping | Pass: found Google Earth on this PC and asked to open it (it wasn't actually opened) |

## Not tested

- Everything after the model step in the first heatmap analysis: width prediction, final chart, and the dents saved. The 26 inch run found 0 dents, which may be because of the odometer data (22).
- Dig sheet Save as Image, Save as PDF and Print. These capture the screen or use a real printer.
- Add Weld and Final Dent finishing successfully.
- Graphs with a real client Pipetally.
- Whether calculated values (depth, width, ERF) are correct from an engineering point of view.
- Exit > Yes, and two people using the app at once.
- Old files that `main_test.py` doesn't use, such as `main.py` and `main1.py`.

## Suggested order

1. Quick fixes: 1, 2, 5, 8, 14, 15, 24, 25.
2. Background errors (7), so later problems show a message instead of a freeze.
3. Database layout together: 11, 12, 16, 17, 19, 30.
4. One set of project settings everywhere: 3, 4, 9, 18, 34.
5. The clock labels for 12 inch (10).
6. **Needs someone to supply it:** the real width model (13), correct 26 inch data (22), and settings for the other sizes (20).
