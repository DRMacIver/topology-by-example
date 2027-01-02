---
name: 'Countable separation at closed points of the quotient of a collectionwise Hausdorff D-space'
kind: implication
hypotheses: [van-douwen-d-space, collectionwise-hausdorff]
conclusion: countable-closed-point-separation
status: lean
lean: TopologyByExample.CountableClosedPointSeparation.of_vanDouwen
lean_proof: >-
  TopologyByExample.CountableClosedPointSeparation.of_vanDouwen h1
    TopologyByExample.CurveTests.separates_of_collectionwiseHausdorff
---
## Statement

Every [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[D-space](../properties/van-douwen-d-space.md) has
[countable separation at closed points of its Kolmogorov quotient](../properties/countable-closed-point-separation.md).

## Proof

For a closed point $p$ and a countable closed discrete set $D$
missing it, the union $D\cup\{p\}$ is closed and discrete.
Expand its points to disjoint open sets. The open set about $p$ and
the union of the others separate $p$ and $D$.
The [separation property passes to the quotient](van-douwen-closed-point-separation.md). $\blacksquare$
