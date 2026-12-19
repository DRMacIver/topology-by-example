---
name: Weight of countable-dimensional coherent core-compact $d$-spaces at $\aleph_1$
kind: implication
hypotheses: [cardinality-aleph-one, core-compact, coherent, d-space, countable-dimensional]
conclusion: weight-at-most-c
status: lean
lean: TopologyByExample.CoreWeight.weight_of_countableDimensional
---
## Statement

A [countable-dimensional](../properties/countable-dimensional.md)
[coherent](../properties/coherent.md)
[core-compact](../properties/core-compact.md)
[$d$-space](../properties/d-space.md) of
[cardinality $\aleph_1$](../properties/cardinality-aleph-one.md) has
[weight at most $\mathfrak c$](../properties/weight-at-most-c.md).

## Proof

Write the space as a countable union of zero-dimensional subspaces.
Each is $T_0$ since the ambient space is a $d$-space. A clopen basis
then separates distinct points by disjoint open sets. Thus each of
these subspaces is Hausdorff and the
[weight bound for a countable Hausdorff cover](aleph-one-hausdorff-layers-weight.md)
applies. $\blacksquare$
