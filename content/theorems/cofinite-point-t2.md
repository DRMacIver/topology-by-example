---
name: A cofinite-point extension is Hausdorff iff the space is discrete
kind: transfer
operator: cofinite-point
clauses:
  - [~result.t2, arg1.discrete]
  - [~arg1.discrete, result.t2]
lean_proof: >-
  ⟨TopologyByExample.CofinitePoint.t2Space_iff.mp,
  TopologyByExample.CofinitePoint.t2Space_iff.mpr⟩
status: lean
lean: TopologyByExample.CofinitePoint.t2Space_iff
---
## Statement

The [cofinite-point extension](../operators/cofinite-point.md) $E(X)$ is
[Hausdorff](../properties/t2.md) if and only if $X$ is
[discrete](../properties/discrete.md).

## Proof

In a Hausdorff extension every $x\in X$ has an open neighbourhood
disjoint from some neighbourhood of the new point. Such an open
neighbourhood is finite, so deleting its other points leaves an open
singleton. Conversely, if $X$ is discrete, every original singleton
is open and closed in $E(X)$. Any pair can be separated by such a
singleton and its complement. $\blacksquare$
