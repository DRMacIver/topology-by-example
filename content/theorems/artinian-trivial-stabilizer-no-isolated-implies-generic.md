---
name: A trivial point stabilizer can force a generic point
kind: implication
hypotheses: [artinian, ~nontrivial-point-stabilizers, ~has-isolated-point]
conclusion: has-generic-point
status: lean
lean: TopologyByExample.PointStabilizers.generic
---
## Statement

In an [Artinian](../properties/artinian.md) space without
[isolated points](../properties/has-isolated-point.md), a point with
[trivial stabilizer](../properties/nontrivial-point-stabilizers.md)
is [generic](../properties/has-generic-point.md).

## Proof

Let $p$ have trivial stabilizer. Two distinct topologically
indistinguishable points different from $p$ could be interchanged
by a homeomorphism fixing $p$. Hence the complement of $p$ is
[T₀](../properties/t0.md).

Every nonempty open set contains a minimal nonempty open set $V$.
An open set meeting $V$ must contain it, so its points are
indistinguishable. As $V$ cannot be a singleton, it must contain
$p$. Thus $p$ belongs to every nonempty open set.
