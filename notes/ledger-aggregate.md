@def showall = true

@def title = "从流水到汇总：Julia 字典与分组聚合 · 王心怡"

~~~
<div class="sec-title">
  <h2>Julia 笔记</h2>
  <span class="rule"></span>
  <span class="sec-num">03</span>
</div>
<p class="sec-sub">2026-12-25 · 从流水到汇总：Julia 字典与分组聚合</p>
~~~
假设有一组按类别记录的日常支出，用 `Dict` 就能完成最基础的分组求和，不需要额外安装包：

```julia:code1
ledger = [
    ("餐饮", 86.5), ("交通", 12.0), ("餐饮", 43.0),
    ("图书", 68.0), ("交通", 7.5), ("餐饮", 25.5),
]

totals = Dict{String,Float64}()
for (cat, amt) in ledger
    totals[cat] = get(totals, cat, 0.0) + amt
end

for (cat, amt) in sort(collect(totals), by = x -> -x[2])
    println(rpad(cat, 8), " ¥", round(amt, digits=2))
end
println("合计：¥", round(sum(t -> t[2], ledger), digits=2))
```

下一步可以试试把流水写成 CSV，再配合 `CSV.jl` 与 `DataFrames.jl` 做更完整的分析。

~~~
<p><a href="/notes/">← 返回笔记列表</a></p>
~~~
