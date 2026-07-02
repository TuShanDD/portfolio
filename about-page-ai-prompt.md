# About 页面 AI 绘图提示词（精确复刻版）

## 使用说明
将下方提示词输入 Midjourney / DALL-E 3 / Stable Diffusion / Flux 等 AI 绘图工具，可生成与当前作品集 About 页面高度相似的设计效果图。

---

## 英文提示词（推荐用于 Midjourney / DALL-E）

```
A dark-themed portfolio "About Me" page screenshot, ultra-minimalist design, pure black background (#050816), 16:9 or 4:3 aspect ratio, no 3D elements, flat 2D layout.

LAYOUT STRUCTURE (exact positions preserved):
- Full viewport height section, centered vertically
- Two-column grid layout, left side 45% width, right side 55% width, gap 100px
- Max content width 1700px, centered on page
- Left side: a vertical portrait photo area (380px wide, 520px+ tall, aspect ratio 3:4), dark gray placeholder background (#1a1a1a), border-radius 0 (sharp corners)
- Right side: text content block, left-aligned

TYPOGRAPHY (Inter / system sans-serif font):
- Title "ABOUT ME" (two lines, "ABOUT" on first line, "ME" on second line, stacked vertically), bold 700 weight, font-size 64px, letter-spacing -1px, color #ffffff, margin-bottom 40px
- Body text paragraph 1: "我是王铂瑄，一名热衷于视觉设计的创作者。毕业于石家庄职业技术学院广告艺术设计专业，在校期间，我的毕业设计《隆兴寺文创产品系列设计》获得优秀毕业设计奖并在学校展出。", font-size 18px, line-height 1.8, color #a0a0a0, margin-bottom 30px
- Body text paragraph 2: "我擅长运用 AI、PS、PR、剪影等设计软件，对 AI 工具亦有涉猎。学习能力强，能够快速掌握新技术并应用于实际项目中。", same style as paragraph 1
- Contact section label "EMAIL": uppercase, font-size 14px, letter-spacing 1px, color #666666, margin-bottom 15px
- Contact section value "wangboxuan@email.com": font-size 18px, color #ffffff
- Contact section label "LOCATION": same as EMAIL label
- Contact section value "Shijiazhuang, Hebei": same as EMAIL value
- Stats grid title "优秀毕业设计": bold 700, font-size 42px, color #ffffff, white-space nowrap
- Stats grid label "隆兴寺文创系列": font-size 14px, letter-spacing 1px, color #666666
- Stats grid title "广告艺术": same as 优秀毕业设计
- Stats grid label "设计专业": same as 隆兴寺文创系列
- Stats grid title "AI+PS+PR": same as 优秀毕业设计
- Stats grid label "设计工具": same as 隆兴寺文创系列

SPACING & POSITIONING (pixel-precise):
- Section padding: 150px top and bottom
- Container horizontal padding: 60px left and right
- Left-right gap between image and text: 100px
- Image block centered in left column (margin: 0 auto)
- Contact info row: flex row, gap 60px, margin 50px 0
- Stats grid: 3 equal columns, gap 40px, margin-top 60px
- Text block top alignment: centered vertically relative to image

COLOR PALETTE (exact hex codes):
- Page background: #050816 (deep dark blue-purple)
- Card/placeholder background: #1a1a1a (dark gray)
- Primary text: #ffffff (white)
- Secondary text: #a0a0a0 (medium gray)
- Label text: #666666 (dark gray)
- Gradient overlay: 4 radial gradient blobs (blue #5064f0, purple #8c50dc) on background, animated slowly

BACKGROUND EFFECTS (preserve exactly):
- Deep dark blue-purple gradient background (#050816)
- 4 soft radial gradient light blobs (2 blue, 2 purple) positioned at corners, low opacity (0.6-0.7), large ellipse size (130%+)
- Subtle grain/noise texture overlay (opacity 0.3, mix-blend-mode overlay)
- Slow drifting animation on background blobs (45s cycle, barely noticeable)

IMAGE PLACEHEMENT (exact):
- Position: left column, vertically centered
- Size: 380px wide (max), height auto (min 520px), object-fit: contain
- Background: solid #1a1a1a (dark gray, no image loaded placeholder)
- No border, no border-radius, sharp corners
- Image vertically centered in container

TEXT GEOMETRY (preserve positions):
- "ABOUT" (64px bold) at top of right column, left-aligned
- "ME" (64px bold) immediately below "ABOUT", left-aligned
- Paragraph 1 starts 40px below "ME"
- Paragraph 2 starts 30px below paragraph 1
- Contact row starts 50px below paragraph 2
- Stats grid starts 60px below contact row
- All text left-aligned, no centering

RESPONSIVE NOTES (for reference only):
- On screens < 1200px: single column, image on top, text below
- On screens < 768px: title 36px, stats font 32px

STYLE KEYWORDS: dark mode, minimalist, portfolio, about page, precise layout, Inter font, no decoration, flat design, developer portfolio aesthetic, 2024 trend
--ar 16:9 --v 6.1
```

---

## 中文提示词（用于 Stable Diffusion / 本地模型）

```
暗色主题作品集"关于我"页面截图，极简设计，纯黑背景（#050816），16:9 比例，无 3D 元素，纯平面 2D 布局。

【布局结构 - 精确位置保留】
- 全视口高度 section，垂直居中
- 双栏网格布局，左侧占 45% 宽度，右侧占 55% 宽度，栏间距 100px
- 内容最大宽度 1700px，页面居中
- 左侧：竖版照片区域（宽 380px，高 520px+，长宽比 3:4），深灰占位背景（#1a1a1a），无圆角（直角）
- 右侧：文本内容块，左对齐

【字体样式 - Inter / 系统无衬线字体】
- 标题"ABOUT ME"（两行，"ABOUT" 在第一行，"ME" 在第二行，垂直堆叠），字重 700，字号 64px，字间距 -1px，颜色 #ffffff，底部间距 40px
- 正文段落 1："我是王铂瑄，一名热衷于视觉设计的创作者。毕业于石家庄职业技术学院广告艺术设计专业，在校期间，我的毕业设计《隆兴寺文创产品系列设计》获得优秀毕业设计奖并在学校展出。"，字号 18px，行高 1.8，颜色 #a0a0a0，底部间距 30px
- 正文段落 2："我擅长运用 AI、PS、PR、剪影等设计软件，对 AI 工具亦有涉猎。学习能力强，能够快速掌握新技术并应用于实际项目中。"，样式同段落 1
- 联系信息标签"EMAIL"：大写，字号 14px，字间距 1px，颜色 #666666，底部间距 15px
- 联系信息值"wangboxuan@email.com"：字号 18px，颜色 #ffffff
- 联系信息标签"LOCATION"：同 EMAIL 标签
- 联系信息值"Shijiazhuang, Hebei"：同 EMAIL 值
- 统计网格标题"优秀毕业设计"：字重 700，字号 42px，颜色 #ffffff，不换行
- 统计网格标签"隆兴寺文创系列"：字号 14px，字间距 1px，颜色 #666666
- 统计网格标题"广告艺术"：同"优秀毕业设计"
- 统计网格标签"设计专业"：同"隆兴寺文创系列"
- 统计网格标题"AI+PS+PR"：同"优秀毕业设计"
- 统计网格标签"设计工具"：同"隆兴寺文创系列"

【间距与定位 - 像素级精确】
- Section 内边距：上下各 150px
- 容器水平内边距：左右各 60px
- 图片与文字水平间距：100px
- 图片块在左栏居中（margin: 0 auto）
- 联系信息行：弹性行布局，间距 60px，上下边距 50px
- 统计网格：3 等列，间距 40px，顶部边距 60px
- 文本块垂直对齐：相对图片居中

【配色方案 - 精确十六进制值】
- 页面背景：#050816（深蓝紫）
- 卡片/占位背景：#1a1a1a（深灰）
- 主文本：#ffffff（白）
- 次要文本：#a0a0a0（中灰）
- 标签文本：#666666（暗灰）
- 渐变叠加：4 个径向渐变光斑（蓝 #5064f0、紫 #8c50dc）位于四角，低透明度（0.6-0.7），大椭圆尺寸（130%+）

【背景效果 - 精确保留】
- 深蓝紫渐变背景（#050816）
- 4 个柔和径向渐变光斑（2 蓝 2 紫）位于四角，低透明度（0.6-0.7），大椭圆尺寸
- 细微颗粒/噪点纹理叠加（透明度 0.3，叠加混合模式）
- 背景光斑缓慢漂移动画（45s 周期，几乎不可察觉）

【图片位置 - 精确】
- 位置：左栏，垂直居中
- 尺寸：宽 380px（最大），高度自动（最小 520px），object-fit: contain
- 背景：纯色 #1a1a1a（深灰，无图片加载占位符）
- 无边框，无圆角，直角
- 图片在容器内垂直居中

【文本几何 - 保留位置】
- "ABOUT"（64px 粗体）在右栏顶部，左对齐
- "ME"（64px 粗体）紧接在"ABOUT"下方，左对齐
- 段落 1 在"ME"下方 40px 处开始
- 段落 2 在段落 1 下方 30px 处开始
- 联系信息行在段落 2 下方 50px 处开始
- 统计网格在联系信息行下方 60px 处开始
- 所有文本左对齐，无居中

【风格关键词】暗色模式、极简主义、作品集、关于页面、精确布局、Inter 字体、无装饰、平面设计、开发者作品集美学、2024 趋势
```

---

## 快速版提示词（简化，适合 Flux / Ideogram）

```
Dark portfolio about page, Inter font, left profile photo (380x520px) right text, title "ABOUT ME" 64px bold white, body text 18px gray #a0a0a0, contact info row, 3-column stats grid, deep blue-purple bg #050816, subtle radial gradient blobs, grain texture overlay, minimalist flat design, pixel-perfect layout, 16:9
```

---

## 生成的图片将用于...
- 设计参考 / 灵感
- 向客户展示当前 About 页面效果
- 作为 AI 设计工具的输入，进一步迭代设计

---

## 注意事项
1. **AI 绘图工具无法精确还原像素级间距**，提示词中标注的 px 值仅供参考，实际生成结果可能有偏差
2. **中文字体渲染**可能不准确，建议生成后手动替换文字
3. **背景渐变光斑**可能需要多次生成才能获得理想位置和颜色
4. 推荐使用 **Midjourney v6.1** 或 **DALL-E 3**，对精确布局的理解更好
5. 如果生成结果不符合预期，可以尝试在提示词开头加上 "UI/UX design screenshot of" 或 "portfolio website about page mockup"

---

生成时间：2026-07-02 08:00 GMT+8
对应代码文件：`src/components/About.jsx` + `src/components/About.css`
