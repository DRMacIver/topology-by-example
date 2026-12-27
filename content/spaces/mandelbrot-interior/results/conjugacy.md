---
name: 'Quasiconformal conjugacy on each component'
status: lean
lean: TopologyByExample.quasiconformallyConjugateJulia_of_mem_component
order: 17
---
## Statement

If $c,d$ lie in the same component of $U$, there is a quasiconformal plane
homeomorphism mapping the Julia set $J_c$ onto $J_d$ and intertwining
$f_c$ with $f_d$ there.

## Proof

Each component is connected and misses $\partial M$, so the
[conjugacy theorem](../../../families/quadratic-julia-sets/results/ambient-conjugacy.md)
applies. $\blacksquare$
