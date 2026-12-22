---
name: Point stabilizers from generic and focal points
kind: implication
hypotheses: [alexandrov, has-generic-point, has-focal-point, ~indiscrete, ~has-isolated-point, ~has-closed-point]
conclusion: nontrivial-point-stabilizers
status: lean
lean: TopologyByExample.PointStabilizers.of_generic_focal
---
## Statement

Let $X$ be an [Alexandrov space](../properties/alexandrov.md) with a
[generic point](../properties/has-generic-point.md) and a
[focal point](../properties/has-focal-point.md). Suppose $X$ is not
[indiscrete](../properties/indiscrete.md) and has neither an
[isolated point](../properties/has-isolated-point.md) nor a
[closed point](../properties/has-closed-point.md). Then every
[point stabilizer is nontrivial](../properties/nontrivial-point-stabilizers.md).

## Proof

Let $a$ be generic and $b$ focal. The least open neighbourhood of $a$
is the intersection of all nonempty open sets. It consists of all
generic points and contains at least two points, since $a$ is not
isolated. Dually, the closure of $\{b\}$ is the set of all focal points,
and it contains at least two points since $\{b\}$ is not closed.
These two sets are disjoint, since a point that was both generic and
focal would force every nonempty open set to be $X$.

Given $x\in X$, choose one of the two sets missing $x$ and transpose two
distinct points in it, fixing every other point. This permutation
preserves every open set, since the transposed points are topologically
indistinguishable. It gives a nonidentity homeomorphism fixing $x$.
$\blacksquare$
