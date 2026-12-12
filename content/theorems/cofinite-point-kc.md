---
name: A cofinite-point extension is KC iff the space is discrete
kind: transfer
operator: cofinite-point
clauses:
  - [~result.kc-space, arg1.discrete]
  - [~arg1.discrete, result.kc-space]
lean_proof: >-
  ⟨TopologyByExample.CofinitePoint.kcSpace_iff.mp,
  TopologyByExample.CofinitePoint.kcSpace_iff.mpr⟩
status: lean
lean: TopologyByExample.CofinitePoint.kcSpace_iff
---
## Statement

The [cofinite-point extension](../operators/cofinite-point.md) $E(X)$ is
[KC](../properties/kc-space.md) if and only if $X$ is
[discrete](../properties/discrete.md).

## Proof

For every $A\subseteq X$, the complement of $A$ in $E(X)$ contains
the new point and is therefore compact, since any neighbourhood of
that point omits only finitely many points. If $E(X)$ is KC then this
complement is closed, so $A$ is open in $X$. Conversely, for discrete
$X$ the extension is [Hausdorff](cofinite-point-t2.md), hence KC.
$\blacksquare$
