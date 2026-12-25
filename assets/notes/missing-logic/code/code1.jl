# This file was generated, do not modify it. # hide
using Statistics

amounts = [120, missing, 85, missing, 93]
println("比较结果：", [a > 90 for a in amounts])
println("跳过缺失后的均值：", mean(skipmissing(amounts)))
println("把缺失当作 0 后的均值：", mean(coalesce.(amounts, 0)))