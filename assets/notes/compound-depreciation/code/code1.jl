# This file was generated, do not modify it. # hide
principal, rate, years = 10_000.0, 0.04, 5
fv = principal * (1 + rate)^years
println("复利终值 = ", round(fv, digits=2), " 元")