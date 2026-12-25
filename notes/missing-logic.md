@def showall = true

@def title = "missing 的三值逻辑：会计数据清洗的陷阱 · 王心怡"

~~~
<div class="sec-title">
  <h2>Julia 笔记</h2>
  <span class="rule"></span>
  <span class="sec-num">03</span>
</div>
<p class="sec-sub">2026-12-25 · missing 的三值逻辑：会计数据清洗的陷阱</p>
~~~
在 Julia 里，`missing` 表示「值缺失」，它在比较与统计中会传播，而不是被当作 0 或 false。
做财务数据清洗时，这一点尤其重要。

```julia:code1
using Statistics

amounts = [120, missing, 85, missing, 93]
println("比较结果：", [a > 90 for a in amounts])
println("跳过缺失后的均值：", mean(skipmissing(amounts)))
println("把缺失当作 0 后的均值：", mean(coalesce.(amounts, 0)))
```

### 两个常用处理

- `skipmissing(x)`：统计时直接忽略缺失项，适合「未知金额」；
- `coalesce.(x, 0)`：把缺失项替换成默认值，适合确认缺失就代表 0 的场景。

~~~
<p><a href="/notes/">← 返回笔记列表</a></p>
~~~
