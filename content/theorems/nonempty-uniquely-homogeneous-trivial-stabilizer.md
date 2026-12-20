---
name: Trivial point stabilizers in nonempty uniquely homogeneous spaces
kind: implication
hypotheses: [uniquely-homogeneous, ~empty-space-property]
conclusion: ~nontrivial-point-stabilizers
status: lean
lean: TopologyByExample.PointStabilizers.trivial_of_uniquelyHomogeneous
---
## Statement

Every nonempty [uniquely homogeneous](../properties/uniquely-homogeneous.md)
space has a [trivial point stabilizer](../properties/nontrivial-point-stabilizers.md).

## Proof

Choose a point $x$ in the space. Exactly one homeomorphism takes $x$ to
itself, and the identity does so. $\blacksquare$
