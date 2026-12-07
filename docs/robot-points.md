# robot1.pts — 點座標參考

以下為使用者提供的控制器點位表照片，供 Pick and Place 與 Stack 專案對照。

![robot1.pts 點座標照片](images/robot-points.jpg)

## 程式使用的點位與 Local 座標系

| 專案 | 點位 | 照片中的 Local |
| --- | --- | --- |
| Pick and Place | Infeed_Token、Infeed_Block | 3 |
| Pick and Place | Align_Token、Align_Block | 2 |
| Pick and Place | Tray_Token、Tray_Block | 1 |
| Pick and Place | Retract_Safe | 0 |
| Stack | Pick_Token、Pick_Block、Stack_Point | 0 |

照片另包含 HOME、Retract_Align 與 P_0；目前這兩份程式未引用這些點位。

照片保留原始內容，未重繪或修改。各點位座標需連同 Local 座標系、工具與姿態設定解讀，不能只將畫面上的 XYZ 當成同一座標系的數值。這張照片供查閱，不能直接匯入控制器；精確數值與完整欄位以設備端 `robot1.pts` 及專案設定為準。目前尚未收錄原生 `.pts` 或 Local 座標系定義檔。
