---
name: "A nondegenerate compact connected subset and a countable dispersion set give a σ-compact group"
kind: implication
hypotheses: [admits-topological-group-structure, has-countable-dispersion-set, ~punctiform]
conclusion: sigma-compact
status: lean
lean: TopologyByExample.DispersionGroups.sigmaCompact
---
## Statement

A [topological group](../properties/admits-topological-group-structure.md)
that has a [countable dispersion set](../properties/has-countable-dispersion-set.md)
and contains a [nondegenerate compact connected subset](../properties/punctiform.md)
is [σ-compact](../properties/sigma-compact.md).

## Proof

Take such a subset $K$ and a countable dispersion set $D$. The sets
$dK^{-1}$ for $d\in D$ [cover the group](dispersion-group-cover.md)
and are compact by continuity of inversion and translation. $\blacksquare$
