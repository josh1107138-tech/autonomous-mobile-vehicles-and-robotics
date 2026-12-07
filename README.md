# autonomous-mobile-vehicles-and-robotics

自主移動載具與機器人概論 — 課程專案倉庫

## 程式專案

| 專案 | 內容 | 入口函式 |
| --- | --- | --- |
| [Pick and Place](pick-and-place/) | Token 與 Block 取料、對位、放入托盤 | `main` |
| [Stack](stack/) | Token 與 Block 交錯堆疊 | `Stack_main` |

各資料夾包含 `.prg` 程式及 README，說明流程、參數、點位與待確認事項。

目前保留使用者提供的動作邏輯，僅整理排版；未在機器人控制器或模擬器編譯、執行。示教點位、工具設定與 I/O 設定需由實際控制器專案提供。兩份範例分開保存，合併使用前需處理同名全域變數。
