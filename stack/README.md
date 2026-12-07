# Stack — 交錯堆疊

收錄使用者提供的 Token 與 Block 交錯堆疊程式。依語法判斷為 Epson SPEL+，以 `.prg` 保存；控制器與開發環境版本尚待確認。

## 檔案與入口

- [stack.prg](stack.prg)：入口函式為 `Stack_main`。
- 此次依儲存庫最新程式同步文件，未更動程式碼。

## 流程

1. 開啟 Motor、設定 Power High 與動作參數，選用 Tool 1，設定兩種物料高度為 6.0、初始堆疊高度為 0、退避高度偏移為 50。
2. 索引 I 由 9 遞減至 0，共十輪。
3. 每輪先取一個 Token 放至 Stack_Point，再將 StackHeight 加上 TokenHeight。
4. 接著取一個 Block 放至同一堆疊點，再將 StackHeight 加上 BlockHeight。
5. 輸出完成訊息與累計高度。

依目前參數，共放置十個 Token 與十個 Block；程式計算的最終高度為 120.0。這是依迴圈計算的預期值，尚非實機量測結果。座標單位需以控制器設定確認。

## 動作參數

| 項目 | 目前設定 |
| --- | --- |
| Speed / Accel | 100 / 50, 50 |
| SpeedS / AccelS | 1000 / 10000 |
| TokenHeight / BlockHeight | 6.0 / 6.0 |
| SafeHeight | 50 |

## 必要設備設定

| 項目 | 用途 |
| --- | --- |
| Pick_Token | Token 取料基準點 |
| Pick_Block | Block 取料基準點 |
| Stack_Point | 堆疊放料基準點 |
| Tool 1 | 工具設定 |
| 輸出 8 | On 8 取料、Off 8 放料，實際設備與極性待確認 |

取料高度依索引計算為 54、48、42、36、30、24、18、12、6、0；每次接近及退避高度另加 SafeHeight。放料高度使用放置前的 StackHeight。

## 待確認事項

- Block 取料後抬升已改用 `Blocks * BlockHeight + SafeHeight`，與其接近及取料使用的變數一致，先前的變數誤用已修正。
- 程式已包含 Motor、Power、Speed、Accel、SpeedS、AccelS 初始化；仍未包含獨立的起始或結束退避點。
- 與 Pick and Place 範例有同名全域變數，現階段分開保存。若要合併到同一控制器專案，需先確認變數宣告及入口安排。
- 已附上 [robot1.pts 點座標照片](../docs/robot-points.md)，Pick_Token、Pick_Block 與 Stack_Point 均使用 Local 0。原生點位檔、工具校正及控制器專案檔尚未提供。SafeHeight 是 Z 偏移參數，路徑是否可行仍需依設備驗證。

尚未在控制器或模擬器中編譯、驗證路徑或執行。
