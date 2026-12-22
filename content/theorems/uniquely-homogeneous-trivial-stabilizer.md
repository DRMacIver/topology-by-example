---
name: Trivial point stabilizers in uniquely homogeneous spaces
kind: implication
hypotheses: [uniquely-homogeneous, ~empty-space-property]
conclusion: ~nontrivial-point-stabilizers
status: lean
lean: TopologyByExample.PointStabilizers.not_of_unique
---
## Statement

Every [nonempty](../properties/empty-space-property.md)
[uniquely homogeneous](../properties/uniquely-homogeneous.md)
space has a point with
[trivial stabilizer](../properties/nontrivial-point-stabilizers.md).

## Proof

Choose any point $x$. There is just one homeomorphism taking $x$ to
itself, and the identity does so. $\blacksquare$
