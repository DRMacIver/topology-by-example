---
name: 'Countable separation at closed points of the quotient of pseudonormal spaces with a countable homeomorphism group'
kind: implication
hypotheses: [pseudonormal, countable-homeomorphism-group]
conclusion: countable-closed-point-separation
status: lean
lean: TopologyByExample.CountableClosedPointSeparation.of_pseudonormal
lean_proof: >-
  TopologyByExample.CountableClosedPointSeparation.of_pseudonormal
    TopologyByExample.CompactPointClosures.fibres_countable
---
## Statement

Every [pseudonormal](../properties/pseudonormal.md) space with
a [countable homeomorphism group](../properties/countable-homeomorphism-group.md) has
[countable separation at closed points of its Kolmogorov quotient](../properties/countable-closed-point-separation.md).

## Proof

The hypothesis on homeomorphisms makes each class of
indistinguishable points [countable](countable-homeomorphism-group-finite-inseparable-points.md).
Hence [pseudonormality passes to the quotient](kolmogorov-quotient-pseudonormal-countable-fibres.md).
A closed singleton is countable, so it can be separated by disjoint
open sets from every disjoint closed set, in particular from a
countable closed discrete set. $\blacksquare$
