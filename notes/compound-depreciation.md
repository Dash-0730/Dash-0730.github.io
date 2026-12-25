@def showall = true

@def title = "复利与折旧：用 Julia 做智能会计计算 · 王心怡"

~~~
<div class="sec-title">
  <h2>Julia 笔记</h2>
  <span class="rule"></span>
  <span class="sec-num">03</span>
</div>
<p class="sec-sub">2026-12-25 · 复利与折旧：用 Julia 做智能会计计算</p>
~~~
### 复利终值

本金 10,000 元，年利率 4%，存 5 年，按年复利计息：

```julia:code1
principal, rate, years = 10_000.0, 0.04, 5
fv = principal * (1 + rate)^years
println("复利终值 = ", round(fv, digits=2), " 元")
```

### 直线法折旧

固定资产原值 120,000 元，预计净残值 6,000 元，预计使用年限 5 年：

```julia:code2
cost, residual, life = 120_000.0, 6_000.0, 5
annual = (cost - residual) / life
for y in 1:life
    println("第 ", y, " 年：折旧 ", round(annual, digits=2),
            "，年末账面价值 ", round(cost - annual * y, digits=2))
end
```

把公式写成代码的好处是：参数一改，整张表自动重算，结果也更容易复核。

~~~
<p><a href="/notes/">← 返回笔记列表</a></p>
~~~
