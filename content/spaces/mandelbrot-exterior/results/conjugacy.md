---
name: 'One quasiconformal conjugacy class on the escape locus'
status: lean
lean: TopologyByExample.quasiconformallyConjugateJulia_of_escape
order: 7
---
## Statement

For any $c,d\in E$ there is a quasiconformal homeomorphism $H$ of the plane
with $H(J_c)=J_d$ and $H\circ f_c=f_d\circ H$ on $J_c$.

## Proof

The exterior is [connected](../connected.md) and misses $\partial M$.
Apply the [conjugacy theorem](../../../families/quadratic-julia-sets/results/ambient-conjugacy.md). $\blacksquare$
