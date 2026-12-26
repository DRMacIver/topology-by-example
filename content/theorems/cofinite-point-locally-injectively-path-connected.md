---
name: Local injective path connectedness at a cofinite point
kind: transfer
operator: cofinite-point
clauses:
  - [~arg1.t2, ~arg1.locally-injectively-path-connected, arg1.has-isolated-point, result.locally-injectively-path-connected]
status: lean
lean: TopologyByExample.CofinitePoint.locally_of_locally
lean_proof: 'fun _ _ ↦ or_iff_not_imp_left.mpr (fun hn ↦ TopologyByExample.CofinitePoint.locally_of_locally hn)'
---
## Statement

Suppose that $X$ is [Hausdorff](../properties/t2.md) and
[locally injectively path connected](../properties/locally-injectively-path-connected.md)
and has no [isolated point](../properties/has-isolated-point.md).
Then its [cofinite-point extension](../operators/cofinite-point.md)
is locally injectively path connected.

## Proof

The old space is open, so its neighbourhood bases still work there.
Every open set containing the new point is itself injectively path
connected. Indeed, its trace on $X$ is open and inherits all three
hypotheses. The open set is the cofinite-point extension of this trace,
so [injective paths through the new point](cofinite-point-injectively-path-connected.md)
suffice. $\blacksquare$
