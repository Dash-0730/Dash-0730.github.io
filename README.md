# 王心怡 · 个人主页（Julia Franklin.jl）

山东财经大学智能会计专业大三学生王心怡的个人主页，使用 Julia 的 [Franklin.jl](https://franklinjl.org/) 构建，已部署到 GitHub Pages：**https://dash-0730.github.io/**

## 目录结构

- `config.md` — 站点全局变量（`github_user`、`email` 等）
- `utils.jl` — Julia 辅助函数（`{{notes}}` 生成笔记卡片，`{{year}}` 生成年份）
- `_layout/` — 页头、导航、页脚 HTML 模板
- `_css/style.css` — 站点样式（支持明暗主题与响应式）
- `index.md` / `about.md` / `study.md` / `notes.md` / `contact.md` / `en.md` — 各页面
- `notes/` — Julia 笔记，代码块在构建时真实执行并输出
- `deploy.ps1` — 一键重新构建并推送到 GitHub Pages

## 本地预览

```bash
julia -e 'using Pkg; Pkg.add(["Franklin", "NodeJS"]); using NodeJS; run(`$(npm_cmd()) install highlight.js`); using Franklin; serve()'
```

打开 <http://localhost:8000/>。构建静态文件：

```bash
julia -e 'using Franklin; optimize(minify=false)'
```

生成结果在 `__site/`。

## 更新上线

在 PowerShell 中设置令牌后运行脚本（令牌仅用于本次推送，不会写入仓库）：

```powershell
$env:GITHUB_TOKEN = "你的 GitHub Token（需 repo 权限）"
.\deploy.ps1 -JuliaExe "C:\path\to\julia.exe"
```

脚本会用 Franklin 重新构建 `__site/`，源码推送到 `main`，构建产物推送到 `gh-pages`（GitHub Pages 当前以 `gh-pages` 为源）。
