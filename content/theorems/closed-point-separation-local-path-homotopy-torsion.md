---
name: 'Torsion and local homotopy of paths with countable separation in the quotient'
kind: implication
hypotheses: [local-path-homotopy, compact-point-closures, finite-dimensional, aspherical, countable-closed-point-separation]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.CWComplexes.CyclicChains.torsionFree_of_paths
lean_proof: >-
  TopologyByExample.CWComplexes.CyclicChains.torsionFree_of_paths h1
    (TopologyByExample.CountableClosedPointSeparation.simplex h5 h2)
---
## Statement

Let $X$ be [finite-dimensional](../properties/finite-dimensional.md)
and [aspherical](../properties/aspherical.md), with
[local homotopy of parallel paths](../properties/local-path-homotopy.md),
[compact point closures](../properties/compact-point-closures.md)
and [countable separation at closed points of its Kolmogorov quotient](../properties/countable-closed-point-separation.md).
Then $X$ has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

Every standard simplex is compact and metrisable, hence sequential.
The [closure of the image of each singular simplex is therefore compact](closed-point-separation-sequential-images.md).
Apply the [torsion criterion for local homotopy of paths](aspherical-refined-path-torsion.md). $\blacksquare$
