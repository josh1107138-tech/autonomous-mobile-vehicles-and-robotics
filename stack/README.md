# Stack — 交錯堆疊

收錄使用者提供的 Token 與 Block 交錯堆疊程式。依語法判斷為 Epson SPEL+，以 `.prg` 保存；控制器與開發環境版本尚待確認。

## 檔案與入口

- [stack.prg](stack.prg)：入口函式為 `Stack_main`。
- 本次僅整理縮排與空白，保留原始命令、變數、參數及執行順序。

## 流程

1. 選用 Tool 1，設定兩種物料高度為 6.0、初始堆疊高度為 0、退避高度偏移為 50。
2. 索引 I 由 4 遞減至 0，共五輪。
3. 每輪先取一個 Token 放至 Stack_Point，再將 StackHeight 加上 TokenHeight。
4. 接著取一個 Block 放至同一堆疊點，再將 StackHeight 加上 BlockHeight。
5. 輸出完成訊息與累計高度。

依目前參數，共放置五個 Token 與五個 Block；程式計算的最終高度為 60.0。這是依迴圈計算的預期值，尚非實機量測結果。座標單位需以控制器設定確認。

## 必要設備設定

| 項目 | 用途 |
| --- | --- |
| Pick_Token | Token 取料基準點 |
| Pick_Block | Block 取料基準點 |
| Stack_Point | 堆疊放料基準點 |
| Tool 1 | 工具設定 |
| 輸出 8 | On 8 取料、Off 8 放料，實際設備與極性待確認 |

取料高度依索引計算為 24、18、12、6、0；每次接近及退避高度另加 SafeHeight。放料高度使用放置前的 StackHeight。

## 待確認事項

- `Stack_Pick_Infeed_Block` 最後一行使用 `Tokens * TokenHeight` 計算抬升高度，而前面的接近及取料使用 `Blocks * BlockHeight`。目前索引及高度相同，所以計算結果一致；日後兩種物料高度不同時，這段會產生不同的退避高度。原碼保留，尚未擅自修改。
- 程式未包含 Motor、Power、Speed、Accel 等初始化，也未包含起始或結束退避點；執行條件需由控制器專案或操作流程提供。
- 與 Pick and Place 範例有同名全域變數，現階段分開保存。若要合併到同一控制器專案，需先確認變數宣告及入口安排。
- 未提供示教點位座標、工具校正及控制器專案檔。SafeHeight 是 Z 偏移參數，路徑是否可行仍需依設備驗證。

尚未在控制器或模擬器中編譯、驗證路徑或執行。
