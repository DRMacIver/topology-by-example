---
name: A focal point in a compact space without closed points
kind: implication
hypotheses: [compact, ~nontrivial-point-stabilizers, ~has-closed-point]
conclusion: has-focal-point
status: lean
lean: TopologyByExample.PointStabilizers.focal
---
## Statement

In a [compact](../properties/compact.md) space without
[closed points](../properties/has-closed-point.md), any point with
[trivial stabilizer](../properties/nontrivial-point-stabilizers.md)
is [focal](../properties/has-focal-point.md).

## Proof

Let $p$ have trivial stabilizer. The complement of $p$ is
[T₀](../properties/t0.md), since a transposition of two
indistinguishable points there would fix $p$. If a point closure
misses $p$, it is a nonempty compact T₀ subspace. It has a closed
point, which is also closed in the ambient space. Thus every point
closure contains $p$.
