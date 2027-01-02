---
name: 'Partial lifts in $T_{1/2}$ spaces without nontrivial convergent sequences'
kind: implication
hypotheses: [t-half, '~has-nontrivial-convergent-sequence']
conclusion: partial-lifts
status: lean
lean: TopologyByExample.LiftedGroups.of_free
lean_proof: >-
  TopologyByExample.LiftedGroups.of_free
    (TopologyByExample.THalfSpace.free_fundamentalGroup_of_no_sequence h1 h2)
---
## Statement

Suppose $X$ is [$T_{1/2}$](../properties/t-half.md) and admits no
[nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md).
Then its fundamental groups admit [partial lifts](../properties/partial-lifts.md).

## Proof

For every basepoint the
[fundamental group is free](t-half-no-injective-convergent-sequence-free-fundamental-groups.md).
Sending a free basis to the letters with the same labels gives a
homomorphic section, which restricts to any finite table. $\blacksquare$
