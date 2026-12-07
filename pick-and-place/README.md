# Pick and Place — 取放與對位

本專案收錄課程使用的 Token 與 Block 取放程式。原始程式由使用者提供，依語法判斷為 Epson SPEL+，以 `.prg` 保存；控制器與開發環境版本尚待確認。

## 檔案

- [pick_and_place.prg](pick_and_place.prg)：主程式與六個取料、對位、放料函式。

## 執行流程

1. 設定馬達、動作參數與 Tool 1，移動至 Retract_Safe。
2. TokenID 由 2 遞減至 0，共執行三次 Token 取料 → 對位 → 放入托盤。
3. BlockID 由 2 遞減至 0，共執行三次 Block 取料 → 對位 → 放入托盤。
4. 返回 Retract_Safe。

Tokens、Blocks 在此代表當前堆疊索引，並非剩餘件數；初始值 2 對應三件物料。

## 參數與位置偏移

| 項目 | 目前設定／計算 |
| --- | --- |
| TokenHeight / BlockHeight | 6.0 |
| 堆疊取料 Z 偏移 | 索引 × 高度，依序為 12、6、0 |
| 取料上方 Z 偏移 | 100 + 索引 × 高度 |
| 托盤 Y 偏移 | 30 × (2 − 索引)，依序為 0、30、60 |
| Speed / Accel | 100 / 50, 50 |
| SpeedS / AccelS | 1000 / 10000 |
| 工具設定 | Tool 1 |
| 多數 I/O 切換後等待 | 0.5 秒 |

以上為程式中的數值；座標單位與速度單位需依實際控制器設定確認。兩個迴圈的上限及托盤公式均固定使用 2，僅修改 Tokens 或 Blocks 初始值不會改變處理數量。

## 必要示教點位

| 點位 | 用途 |
| --- | --- |
| Retract_Safe | 開始及結束時的退避點 |
| Infeed_Token | Token 取料基準點 |
| Infeed_Block | Block 取料基準點 |
| Align_Token | Token 對位基準點 |
| Align_Block | Block 對位基準點 |
| Tray_Token | Token 托盤第一個放料點 |
| Tray_Block | Block 托盤第一個放料點 |

已附上 [robot1.pts 點座標照片與座標系說明](../docs/robot-points.md)。照片中的取料點使用 Local 3、對位點使用 Local 2、托盤點使用 Local 1，Retract_Safe 使用 Local 0；需搭配相應的 Local 座標系設定。尚未提供可匯入的原生點位檔、工具校正或控制器專案設定。

## I/O

程式以 `On 8` 執行取料／重新夾取，以 `Off 8` 執行放料。依流程推測輸出 8 用於夾爪或真空吸附，實際接線與訊號極性需以設備確認。

## 匯入與驗證

將程式加入相容的機器人控制專案，補齊七個示教點位、Tool 1 與輸出 8 的設備設定後，再於對應開發環境編譯。實機執行前需驗證點位、偏移、路徑及 I/O；程式包含 `Motor On` 與 `Power High`。

目前 Block 對位接近命令為 `Move Align_Block +X(10) +Z(5) CP`，已移除先前版本的 `+Y(-6)`；後續仍移至 `Align_Block -X(3)`。此次僅同步文件，未更動程式。尚未在控制器或模擬器中編譯、驗證路徑或執行。

