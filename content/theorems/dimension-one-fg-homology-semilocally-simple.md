---
name: "Semilocal simple connectivity from finitely generated homology"
kind: implication
hypotheses: [t2, normal, dim-at-most-one, finitely-generated-homology]
conclusion: semilocally-simply-connected
status: lean
lean: TopologyByExample.DendriteCriteria.semiSimple_of_fg_homology
---
## Statement

A normal Hausdorff space of dimension at most one with
[finitely generated homology](../properties/finitely-generated-homology.md)
is [semilocally simply connected](../properties/semilocally-simply-connected.md).

## Proof

Apply the [neighbourhood criterion](dimension-one-finite-homology-neighbourhood.md)
over $\mathbb Z$ in degree one. Each point has a neighbourhood with no circle.
Hence the space is
[semilocally simply connected](no-circle-nearby-semilocally-simple.md). $\blacksquare$
