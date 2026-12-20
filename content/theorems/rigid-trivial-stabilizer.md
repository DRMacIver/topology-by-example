---
name: Trivial point stabilizers in rigid spaces
kind: implication
hypotheses: [rigid, ~empty-space-property]
conclusion: ~nontrivial-point-stabilizers
status: lean
lean: TopologyByExample.PointStabilizers.not_of_rigid
---
## Statement

Every [nonempty](../properties/empty-space-property.md)
[rigid](../properties/rigid.md) space has a point with
[trivial stabilizer](../properties/nontrivial-point-stabilizers.md).

## Proof

Choose a point $x$. The only homeomorphism of the space is the identity,
so the stabilizer of $x$ is trivial. $\blacksquare$
