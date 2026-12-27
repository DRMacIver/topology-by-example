---
name: 'Continuum many degree-zero generators in the escaping case'
status: lean
lean: TopologyByExample.rank_H0_filledJuliaSet_of_notMem
order: 32
when: [escaping]
---
## Statement

If $c\notin M$, then $H_0(K_c;R)$ has rank continuum for every nonzero
commutative ring $R$.

## Proof

Here $K_c=J_c$ and [both are Cantor spaces](../../quadratic-julia-sets/results/cantor.md).
Every component is a singleton. The
[degree-zero calculation](../../../theorems/component-homology-rank.md)
applies. $\blacksquare$
