# 05｜影片提示詞範本（Video Prompt Template）

適用於支援「參考圖」的圖生影片工具，例如 Grok Imagine，其他 image-to-video 工具也能照樣使用。
This template works with any image-reference video model (Grok Imagine and others).

## 一、請 AI 助理幫你把每一場寫成英文提示詞（中文）

```
請把下面每一場分鏡，各寫成一則英文的影片生成提示詞，格式如下範本。
規則：
1. 每則都要寫明使用哪一張參考圖（Image 1 / Image 2 / Image 3），
   同一個角色每一場都用同一張。
2. 寫清楚風格、鏡位、光線、氣氛。
3. 角色的台詞用中文，放在「」裡，並註明是誰說的。
4. 每一則 8 秒、16:9。
請依場次編號輸出，方便我逐一貼進影片工具。

【分鏡】
（貼上 12 場分鏡）
【參考圖對應】
Image 1 = （角色名，例如：小狐狸拾光）
Image 2 = （地點，例如：蛋形城鎮）
Image 3 = （交通工具，例如：火車屋）
```

## 二、單場提示詞範本（English）

```
[Scene NN — title]
Reference images: use Image 1 for [character A] (keep face, colors and clothing identical),
Image 2 for [location], Image 3 for [object/vehicle].
Style: [handmade clay miniature stop-motion | children's crayon drawing come to life,
keep visible crayon strokes and paper texture].
Shot: [camera: slow aerial push-in | medium shot | close-up on ...], 16:9, 8 seconds.
Action: [what happens, told through movement and gesture, not labels].
Lighting & mood: [golden sunset glow | moonlit night | warm and hopeful].
Dialogue (spoken in Mandarin Chinese, natural, short):
[Character A]: 「中文台詞」
[Character B]: 「中文台詞」
Keep characters consistent with the reference images. No text overlays, no subtitles.
```

## 三、風格參考（兩種都實用）

| 孩子的作品 | 建議風格詞 |
| --- | --- |
| 蠟筆、粉彩畫 | `children's crayon drawing come to life, keep visible crayon strokes and paper texture, gentle hand-drawn animation` |
| 水彩畫 | `soft watercolor storybook animation, visible paper grain, color bleeding at the edges` |
| 立體黏土／手作 | `handmade clay miniature stop-motion, tactile fingerprints, warm studio light` |
| 電腦生成角色 | `cozy 3D animated short, soft lighting` |

## 四、使用小技巧
- **一次最多生成 4 段**，避免觸發頻率限制。12 場分成 4 + 4 + 4。
- **同一個角色每場都用同一張參考圖**，臉、衣服、配色才不會走樣。
- 生成後把每一段擷取一格出來，**檢查角色一致性**；走樣的那一場，直接重生。
- 台詞聲音不對或嘴型對不上時，只重拍那一場，不用全部重來。
- 提示詞裡把動作寫具體，比寫「很感動」有效得多。

## 五、合併
場次檔存成 `scene01.mp4` ~ `scene12.mp4` 放同一資料夾，然後：

```bash
./scripts/stitch.sh ./我的影片資料夾 film.mp4
```
