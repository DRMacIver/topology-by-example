---
name: 'The cut points form a copy of the rationals'
status: lean
lean: TopologyByExample.RealJuliaStrip.homeomorph_rat_cutPoints
order: 9
---
## Statement

For $L>0$ the cut points of $S_L$ with their subspace topology
are homeomorphic to $\mathbb Q$.

## Proof

They correspond under the base parametrisation $x\mapsto(-2,x)$
to the [full backward orbit of zero](cut-closure.md), a
[copy of the rationals](../../../families/quadratic-julia-sets/results/rational-backward-orbits.md)
since $0\in J_{-2}$. $\blacksquare$
