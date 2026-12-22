---
name: Closed discrete kernels from a point with trivial stabilizer
kind: implication
hypotheses: [compact, has-closed-point, artinian, ~nontrivial-point-stabilizers, ~has-isolated-point]
conclusion: van-douwen-d-space
status: lean
lean: TopologyByExample.PointStabilizers.vanDouwen
---
## Statement

Suppose a [compact](../properties/compact.md)
[Artinian](../properties/artinian.md) space has a
[closed point](../properties/has-closed-point.md), no
[isolated points](../properties/has-isolated-point.md) and a point
with [trivial stabilizer](../properties/nontrivial-point-stabilizers.md).
Then it is a [D-space](../properties/van-douwen-d-space.md).

## Proof

A point $p$ with trivial stabilizer is
[generic](artinian-trivial-stabilizer-no-isolated-implies-generic.md).
Any point closure containing $p$ is the entire space, so it contains
a closed point. A point closure missing $p$ is compact and T₀, since
two indistinguishable points there could be interchanged while
fixing $p$. It too contains a closed point.

Given a neighbourhood assignment, the neighbourhoods assigned to closed
points therefore cover the space. Indeed, any open set meeting the
closure of a singleton contains that singleton. Take a finite subcover.
Its centres form a finite set of closed points, hence a closed discrete
set.
