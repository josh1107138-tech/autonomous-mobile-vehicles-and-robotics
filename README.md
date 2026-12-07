# autonomous-mobile-vehicles-and-robotics

自主移動載具與機器人概論 — 課程專案倉庫

## 程式專案

| 專案 | 內容 | 入口函式 |
| --- | --- | --- |
| [Pick and Place](pick-and-place/) | Token 與 Block 取料、對位、放入托盤 | `main` |
| [Stack](stack/) | Token 與 Block 交錯堆疊 | `Stack_main` |

各資料夾包含 `.prg` 程式及 README，說明流程、參數、點位與待確認事項。

## 點座標參考

[robot1.pts 點位畫面與座標系說明](docs/robot-points.md)

![robot1.pts 點座標照片](docs/images/robot-points.jpg)

程式以目前儲存庫版本為準。此次文件更新未更動程式碼，也未在機器人控制器或模擬器編譯、執行；工具設定、原生點位檔與控制器專案仍需由設備端提供。兩份範例分開保存，合併使用前需處理同名全域變數。
