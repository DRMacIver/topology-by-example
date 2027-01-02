---
name: 'Countable separation at closed points of the quotient of pseudonormal T₀ spaces'
kind: implication
hypotheses: [pseudonormal, t0]
conclusion: countable-closed-point-separation
status: lean
lean: TopologyByExample.CountableClosedPointSeparation.of_pseudonormal
lean_proof: >-
  TopologyByExample.CountableClosedPointSeparation.of_pseudonormal
    TopologyByExample.CompactPointClosures.fibres_t0
---
## Statement

Every [pseudonormal](../properties/pseudonormal.md) [$T_0$](../properties/t0.md)
space has
[countable separation at closed points of its Kolmogorov quotient](../properties/countable-closed-point-separation.md).

## Proof

The quotient is homeomorphic to the original space, so it too
is pseudonormal.
A closed singleton is countable, so it can be separated by disjoint
open sets from every disjoint closed set, in particular from a
countable closed discrete set. $\blacksquare$
