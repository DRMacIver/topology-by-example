---
name: "Semilocal simple connectivity from a finitely generated fundamental group"
kind: implication
hypotheses: [t2, normal, dim-at-most-one, path-connected, finitely-generated-fundamental-group]
conclusion: semilocally-simply-connected
status: lean
lean: TopologyByExample.DendriteCriteria.semiSimple_of_fg_pi
---
## Statement

A path connected normal Hausdorff space of dimension at most one with
[finitely generated fundamental group](../properties/finitely-generated-fundamental-group.md)
is [semilocally simply connected](../properties/semilocally-simply-connected.md).

## Proof

Fix a point. The first integral homology group is the abelianisation
of the fundamental group there, hence finitely generated. The point has
a [neighbourhood without circles](dimension-one-finite-homology-neighbourhood.md).
Hence the space is
[semilocally simply connected](no-circle-nearby-semilocally-simple.md). $\blacksquare$
