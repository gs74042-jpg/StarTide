# 星汐塔罗 · StarTide

**当 AI 遇见东西方神秘学**

星汐塔罗是一款中文互动网页。你可以带着一个问题抽牌，回顾自己在亲密关系中的选择，或在月下古寺中摇签。三个场景共用顶部导航，基础体验无需注册或 API 密钥。

## 功能

| 场景 | 操作与结果 |
| --- | --- |
| AI 塔罗占卜 | 从 78 张塔罗牌中抽牌，选择单张、三张、五张或十张牌阵。翻牌后查看牌义，可按需获取 Kimi 解读并保存长图。 |
| 恋爱人格 | 完成 26 道情境题，查看人格卡、维度分析和相处建议，浏览 16 种人格并进行配对。 |
| 灵境求签 | 摇签、掷筊，阅读 12 支原创签诗的白话解读与行动提示。 |

结果仅供娱乐和自我探索。人格测试不属于专业心理测评。

## 快速体验

下载并解压整个项目。直接用浏览器打开 **StarTide.html** 即可离线体验。需要 AI 解读时，请按下方步骤启动本地服务。

### 启用 Kimi 解读

1. 安装 [Node.js](https://nodejs.org/)，推荐 22 或 24。项目仅使用 Node.js 内置模块，无需安装 npm 依赖。
2. 在 server.cjs 同级新建纯文本文件 **kimi API.txt**，仅填入自己的 AutoDL API 密钥。也可以设置环境变量 KIMI_API_KEY，环境变量优先。服务不会自动读取 .env。
3. Windows 用户双击 **start.cmd**，保留命令行窗口。macOS、Linux 用户在项目根目录运行以下命令，打开终端打印的完整网址。每次启动端口可能不同。

~~~sh
node server.cjs
~~~

4. 进入「塔罗占卜」，选择牌阵，输入问题，例如“这周我该怎样分配复习时间？”。洗牌、抽牌并翻开全部牌，点击「获取 AI 解读」。结果会逐步显示。
5. 在终端按 Ctrl+C 停止服务。

**隐私和费用**　点击解读后，本地服务会将问题、牌阵、牌位、牌名、正逆位和牌面提示发送至 AutoDL，调用 Kimi-K2.5，可能消耗账户额度。请勿输入敏感信息。密钥只由本地服务读取，请勿写入网页或提交到 GitHub。

## 项目结构与开发

| 文件 | 用途 |
| --- | --- |
| StarTide.html | 可直接打开的完整网页，含三个场景和内嵌图片 |
| src/shell.html | 页面容器与导航切换逻辑 |
| src/tarot.html、src/love.html、src/temple.html | 三个场景的 HTML、CSS、JavaScript 和内嵌素材 |
| build.cjs | 将源码合成为单文件网页 |
| server.cjs | 本地 HTTP 服务、密钥配置检查、提示词和流式解读代理 |
| start.cmd | Windows 启动入口 |
| .gitignore | 排除本地密钥、环境配置和压缩包 |

修改 src 下的页面后，在仓库根目录执行以下命令，再刷新网页。构建会覆盖 StarTide.html，请将源码和构建结果一起提交。

~~~sh
node build.cjs
~~~

## 上传 GitHub

1. 新建空仓库，跳过自动创建 README 和 .gitignore。
2. 解压发布包，进入解压目录。通过 Add file → Upload files 上传目录内的文件和 src 文件夹，保留原有层级。确认包含隐藏文件 .gitignore，再提交。不要只上传 ZIP。
3. 也可在解压目录中运行以下命令，将仓库地址替换成自己的地址。提交前检查 git status，确保没有密钥文件。

~~~sh
git init
git add .gitignore README.md StarTide.html src build.cjs server.cjs start.cmd
git status --short
git commit -m "Initial release of StarTide"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/StarTide.git
git push -u origin main
~~~

GitHub Pages 可展示静态页面，访问路径为仓库站点下的 /StarTide.html。Pages 无法运行 server.cjs。当前服务仅监听 127.0.0.1，面向本机使用。若要对外提供付费模型调用，请另行部署后端并配置身份验证、限流和额度保护。

## 常见问题

- **显示离线模式**　关闭直接打开的文件页，改用服务启动后给出的 HTTP 地址。
- **显示服务就绪但解读失败**　就绪只表示密钥格式通过本地检查。请检查网络、AutoDL 模型权限、密钥有效性和余额。当前接口为 https://www.autodl.art/api/v1/chat/completions ，不能直接使用其他平台的密钥。
- **Windows 找不到 node**　安装 Node.js 后重新打开终端，运行 node -v 检查环境变量。
- **切换场景后想回到上一页**　可使用顶部导航或浏览器后退。刷新页面会重置当前操作进度。

## 素材署名

塔罗牌图沿用应用内署名，原画为 Pamela Colman Smith（1909），Steve P. 修复，来源为 [mixvlad/TarotCards](https://github.com/mixvlad/TarotCards)。第三方素材请依照各自授权使用。本仓库未指定开源许可证。
