---
name: "Semilocal simple connectivity from vanishing Euler characteristic"
kind: implication
hypotheses: [t2, normal, dim-at-most-one, euler-characteristic-zero]
conclusion: semilocally-simply-connected
status: lean
lean: TopologyByExample.DendriteCriteria.semiSimple_of_euler
---
## Statement

A normal Hausdorff space of dimension at most one with
[vanishing Euler characteristic](../properties/euler-characteristic-zero.md)
is [semilocally simply connected](../properties/semilocally-simply-connected.md).

## Proof

The first rational homology group is finite-dimensional. Thus each point
has a [neighbourhood without circles](dimension-one-finite-homology-neighbourhood.md).
Hence the space is
[semilocally simply connected](no-circle-nearby-semilocally-simple.md). $\blacksquare$
