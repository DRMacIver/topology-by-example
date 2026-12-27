---
name: 'Degree-zero rank for escaping quadratics'
status: lean
lean: TopologyByExample.rank_H0_juliaSet_of_notMem
order: 60
when: [escaping]
---
## Statement

For $c\notin M$ and every nonzero commutative ring $R$, the module
$H_0(J_c;R)$ has rank continuum.

## Proof

The [Cantor description](cantor.md) gives continuum many components.
Apply the [degree-zero formula](../../../theorems/component-homology-rank.md). $\blacksquare$
