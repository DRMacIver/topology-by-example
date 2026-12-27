---
name: 'Realising the sparse coloured chain'
kind: general
status: lean
lean: TopologyByExample.GammaTowers.sparse_realisable
---
## Statement

The [sparse coloured chain](gamma-tower-sparse-construction.md)
is realised by a tower of least length if and only if
[$\mathfrak t>\aleph_1$](../axioms/tower-number-aleph-one.md).

## Proof

*Sufficiency.* If $\mathfrak t>\aleph_1$, the
[realisation criterion](../families/gamma-towers/results/realisable.md)
applies to every chain.

*Necessity.* The construction uses only even codes. The odd
integers witness failure of hitting, so the same criterion
forces $\mathfrak t>\aleph_1$. $\blacksquare$
