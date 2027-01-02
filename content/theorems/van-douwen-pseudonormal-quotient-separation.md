---
name: 'Countable separation at closed points of the quotient of a pseudonormal D-space'
kind: implication
hypotheses: [van-douwen-d-space, pseudonormal]
conclusion: countable-closed-point-separation
status: lean
lean: TopologyByExample.CountableClosedPointSeparation.of_vanDouwen
lean_proof: >-
  TopologyByExample.CountableClosedPointSeparation.of_vanDouwen h1
    TopologyByExample.CurveTests.separates_of_pseudonormal
---
## Statement

Every [pseudonormal](../properties/pseudonormal.md)
[D-space](../properties/van-douwen-d-space.md) has
[countable separation at closed points of its Kolmogorov quotient](../properties/countable-closed-point-separation.md).

## Proof

A closed singleton is countable, so pseudonormality separates it
from every closed discrete set missing it.
The [separation property passes to the quotient](van-douwen-closed-point-separation.md). $\blacksquare$
