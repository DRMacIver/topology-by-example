---
name: 'The closure of the cut points'
status: lean
lean: TopologyByExample.RealJuliaStrip.closure_cutPoints
order: 8
---
## Statement

For $L>0$ the closure in $S_L$ of the set of cut points equals
$\{-2\}\times[-2,2]$.

## Proof

By the [orbit criterion](cuts.md) the cut points lie on the base
and correspond to the full backward orbit of $0$ in $J_{-2}=[-2,2]$.
The base is closed and this [backward orbit is dense](../../../families/quadratic-julia-sets/results/backward-orbits.md)
in the interval. $\blacksquare$
