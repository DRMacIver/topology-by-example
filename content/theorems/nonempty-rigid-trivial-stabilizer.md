---
name: Trivial point stabilizers in nonempty rigid spaces
kind: implication
hypotheses: [rigid, ~empty-space-property]
conclusion: ~nontrivial-point-stabilizers
status: lean
lean: TopologyByExample.PointStabilizers.trivial_of_rigid
---
## Statement

Every nonempty [rigid](../properties/rigid.md) space has a
[trivial point stabilizer](../properties/nontrivial-point-stabilizers.md).

## Proof

Choose a point $x$ in the space. Its stabilizer is trivial because
the whole homeomorphism group consists of the identity. $\blacksquare$
