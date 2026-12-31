---
name: 'Point stabilizers in generalized ordered spaces containing a nonconstant path'
kind: implication
hypotheses: [go-space, ~totally-path-disconnected]
conclusion: nontrivial-point-stabilizers
status: lean
lean: TopologyByExample.GeneralizedOrderedSpace.nontrivialStabilizers
---
## Statement

A [generalized ordered space](../properties/go-space.md) containing
[a path between distinct points](../properties/totally-path-disconnected.md)
has [nontrivial point stabilizers](../properties/nontrivial-point-stabilizers.md).

## Proof

Fix a point $x$. Take two disjoint closed intervals of positive
length in the [open copy of the real line](go-space-nonconstant-path-implies-uncountable-homeomorphism-group.md)
supplied by the path. One misses $x$. On that interval fix both
endpoints, move the midpoint to another interior point and interpolate
linearly on each half. Extending by the identity gives a nonidentity
homeomorphism fixing $x$. $\blacksquare$
