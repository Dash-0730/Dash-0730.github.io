# 王心怡 · 个人主页（Julia Franklin.jl）

山东财经大学智能会计专业大三学生王心怡的个人主页，使用 Julia 的 [Franklin.jl](https://franklinjl.org/) 构建，通过 GitHub Actions 自动部署到 GitHub Pages。

## 目录结构

- `config.md` — 站点全局变量（作者、GitHub 用户名、邮箱等）
- `utils.jl` — Julia 辅助函数（`{{notes}}` 生成笔记卡片，`{{year}}` 生成年份）
- `_layout/` — 页头、导航、页脚 HTML 模板
- `_css/style.css` — 站点样式（明暗主题）
- `index.md` / `about.md` / `study.md` / `notes.md` / `contact.md` / `en.md` — 各页面
- `notes/` — Julia 笔记，代码块在构建时真实执行并输出
- `.github/workflows/deploy.yml` — 推送后自动构建并部署

## 本地预览

```bash
julia -e 'using Pkg; Pkg.add(["Franklin", "NodeJS"]); using NodeJS; run(`$(npm_cmd()) install highlight.js`); using Franklin; serve()'
```

打开 <http://localhost:8000/>。构建静态文件：

```bash
julia -e 'using Franklin; optimize(minify=false)'
```

生成结果在 `__site/`。

## 发布前需要修改

在 `config.md` 中把 `github_user` 和 `email` 改成自己的真实信息；仓库名需为 `<你的 GitHub 用户名>.github.io`，并在仓库 Settings → Pages → Build and deployment → Source 选择 **GitHub Actions**。
