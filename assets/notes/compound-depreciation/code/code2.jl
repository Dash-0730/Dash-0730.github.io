# This file was generated, do not modify it. # hide
cost, residual, life = 120_000.0, 6_000.0, 5
annual = (cost - residual) / life
for y in 1:life
    println("第 ", y, " 年：折旧 ", round(annual, digits=2),
            "，年末账面价值 ", round(cost - annual * y, digits=2))
end