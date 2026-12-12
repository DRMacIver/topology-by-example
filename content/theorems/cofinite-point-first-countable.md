---
name: First countability of a cofinite-point extension
kind: transfer
operator: cofinite-point
clauses:
  - [~result.first-countable, arg1.first-countable]
  - [~arg1.t1, ~result.first-countable, arg1.countable]
  - [~arg1.countable, ~arg1.first-countable, result.first-countable]
lean_proof: >-
  ⟨TopologyByExample.CofinitePoint.reflectFirstCountable,
  fun _ _ ↦ TopologyByExample.CofinitePoint.countable_of_firstCountable,
  fun _ _ ↦ TopologyByExample.CofinitePoint.firstCountable⟩
status: lean
lean: TopologyByExample.CofinitePoint.reflectFirstCountable
---
## Statement

If the [cofinite-point extension](../operators/cofinite-point.md) $E(X)$
is [first countable](../properties/first-countable.md), so is $X$.
If $X$ is [T₁](../properties/t1.md), then $E(X)$ is first countable
exactly when $X$ is first countable and [countable](../properties/countable.md).
The sufficient condition works without T₁.

## Proof

First countability passes to $X$ as a subspace. If $X$ is T₁, each
original point is omitted by some neighbourhood of the new point $p$.
Given a countable open local base at $p$, its members therefore have
finite complements whose union is $X$, proving countability.

Conversely, local bases at original points remain local bases since $X$
is open. If $X$ is countable there are only countably many finite subsets
of $X$, and hence only countably many open neighbourhoods of $p$. $\blacksquare$
