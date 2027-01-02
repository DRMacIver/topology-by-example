---
name: 'Countable separation at closed points of the quotient of pseudonormal spaces with an abelian homeomorphism group'
kind: implication
hypotheses: [pseudonormal, abelian-homeomorphism-group]
conclusion: countable-closed-point-separation
status: lean
lean: TopologyByExample.CountableClosedPointSeparation.of_pseudonormal
lean_proof: >-
  TopologyByExample.CountableClosedPointSeparation.of_pseudonormal
    TopologyByExample.CompactPointClosures.fibres_abelian
---
## Statement

Every [pseudonormal](../properties/pseudonormal.md) space with
an [abelian homeomorphism group](../properties/abelian-homeomorphism-group.md) has
[countable separation at closed points of its Kolmogorov quotient](../properties/countable-closed-point-separation.md).

## Proof

The hypothesis on homeomorphisms makes each class of
indistinguishable points [countable](abelian-homeomorphism-group-countable-classes.md).
Hence [pseudonormality passes to the quotient](kolmogorov-quotient-pseudonormal-countable-fibres.md).
A closed singleton is countable, so it can be separated by disjoint
open sets from every disjoint closed set, in particular from a
countable closed discrete set. $\blacksquare$
