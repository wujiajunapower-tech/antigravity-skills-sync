# Antigravity Skills Sync

用于在 Windows 与 macOS 之间同步个人安装的 **Antigravity Skills**。

## 已收录的 Skills（7 个）

| Skill | 说明 |
| --- | --- |
| `agent-reach` | 全网调研与多平台信息获取（小红书、X/Twitter、B站、Reddit、GitHub、YouTube、网页等） |
| `hyperframes` | 用 HTML 制作、编辑、动画化并渲染视频 |
| `hyperframes-cli` | HyperFrames 命令行工具（脚手架、预览、渲染等） |
| `hyperframes-registry` | 约 450 个现成 HyperFrames 组件与模板库 |
| `media-use` | 获取/制作视频素材（音乐、音效、图片、配音、调色等） |
| `reverse-any-video` | 将任意视频复刻为可编辑的 HyperFrames 项目 |
| `style-sampling` | 按指定视频风格制作新视频（科普、财经、3D 品牌等） |

## Mac 一键安装

```bash
git clone https://github.com/<你的用户名>/<你的仓库名>.git
cd <你的仓库名>
chmod +x install-mac.sh

# 方式一：复制到 ~/.agents/skills/（默认，最稳妥）
./install-mac.sh

# 方式二：软链接到 ~/.agents/skills/（以后 git pull 自动更新）
./install-mac.sh symlink
```

安装完成后重启 Antigravity 或新建对话即可生效。

## Windows 一键安装

```powershell
.\install-windows.ps1          # 复制模式
.\install-windows.ps1 symlink  # 软链接模式（可能需要管理员权限或开发者模式）
```

## 插件清单（未直接打包进本仓库）

以下插件不直接上传到本仓库，建议在 Mac 的 Antigravity 中按原渠道安装：

1. **Google Drive (`gdrive`)**：原插件包含 OAuth 配置（`auth.json`），为避免泄露或触发 GitHub 安全扫描，请直接在 Mac 的 Antigravity **Plugins Manager / Marketplace** 中搜索安装并登录 Google 账号。
2. **`agy-zh-pack`（中文包，v2.0.36）**：第三方开源插件，请从原仓库获取最新版本：
   - https://github.com/ncdeng/agy-zh-pack

## 备注

- `agent-reach` / `hyperframes` / `media-use` 等 Skill 若依赖本地 CLI 或 Node.js/Python 环境，请在 Mac 上按各自 `SKILL.md` 的说明补齐依赖。
