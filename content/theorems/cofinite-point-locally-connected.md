---
name: Local connectedness of cofinite-point extensions
kind: transfer
operator: cofinite-point
clauses:
  - [~result.locally-connected, arg1.locally-connected]
  - [~arg1.t1, ~arg1.locally-connected, arg1.has-isolated-point, result.locally-connected]
  - [~arg1.discrete, ~result.locally-connected, arg1.finite]
lean_proof: >-
  ⟨TopologyByExample.CofinitePoint.reflectLocallyConnected,
  fun _ _ ↦ or_iff_not_imp_left.mpr
    TopologyByExample.CofinitePoint.locallyConnected_of_no_isolated,
  fun _ h ↦ TopologyByExample.CofinitePoint.finite_of_discrete_locallyConnected h⟩
status: lean
lean: TopologyByExample.CofinitePoint.locallyConnected_iff
---
## Statement

If the [cofinite-point extension](../operators/cofinite-point.md)
$E(X)$ is [locally connected](../properties/locally-connected.md), then so is $X$.
For a [T₁](../properties/t1.md) space $X$, the extension is locally
connected if and only if $X$ is locally connected and has only finitely
many [isolated points](../properties/has-isolated-point.md).

## Proof

Local connectedness passes to the open subspace $X$. For the rest of
the proof assume $X$ is T₁, so the extension is T₁ as well.

Suppose the extension is locally connected. The new point $p$ has
a connected open neighbourhood $W$. Each isolated point of $X$ is
clopen in $E(X)$, so $W$ misses every such point. Only finitely many
points lie outside $W$. In particular, a discrete base must be finite.

Conversely, suppose $X$ is locally connected with finitely many
isolated points. Local connectedness holds at the original points
since $X$ is open. Given an open neighbourhood of $p$, delete the
isolated points of $X$, leaving an open neighbourhood $V$.
In a separation of $V$ both sides would be open in $E(X)$. The side
containing $p$ has finite complement, so the other side is finite.
Every point of a finite open set in a T₁ space is isolated. This
contradicts the choice of $V$. Thus $V$ is connected. $\blacksquare$
