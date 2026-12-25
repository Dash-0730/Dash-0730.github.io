# Franklin 会在构建时自动加载 utils.jl。
# 下面定义几个 hfun_* 函数，在 Markdown 里用 {{notes}}、{{year}} 调用。

const NOTES = [
    (
        date    = "2026-12-25",
        title   = "复利与折旧：用 Julia 做智能会计计算",
        desc    = "从年金终值到直线法折旧，用几行 Julia 代码把会计公式变成可复算的结果。",
        url     = "/notes/compound-depreciation/",
    ),
    (
        date    = "2026-12-25",
        title   = "missing 的三值逻辑：会计数据清洗的陷阱",
        desc    = "缺失值在比较与聚合中的传播规则，以及 coalesce / skipmissing 的正确用法。",
        url     = "/notes/missing-logic/",
    ),
    (
        date    = "2026-12-25",
        title   = "从流水到汇总：Julia 字典与分组聚合",
        desc    = "不依赖第三方包，用 Dict 与列表推导完成一笔简易账目分类汇总。",
        url     = "/notes/ledger-aggregate/",
    ),
]

"""在首页和笔记页生成笔记卡片列表。"""
function hfun_notes()
    io = IOBuffer()
    for n in NOTES
        print(io, """
        <a class="card" href="$(n.url)">
          <div class="card-date">$(n.date)</div>
          <h3>$(n.title)</h3>
          <p>$(n.desc)</p>
        </a>
        """)
    end
    return String(take!(io))
end

"""输出当前年份，用于页脚版权信息。"""
hfun_year() = string(Dates.year(Dates.now()))
