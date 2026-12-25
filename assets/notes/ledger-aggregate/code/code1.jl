# This file was generated, do not modify it. # hide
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