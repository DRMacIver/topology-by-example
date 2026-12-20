---
name: Weak infinite dimension of a uniform-height cone
kind: transfer
operator: uniform-cone
clauses:
  - [~arg1.t2, ~arg1.sigma-compact, ~arg1.weakly-infinite-dimensional, ~result.completely-normal, result.weakly-infinite-dimensional]
  - [~result.weakly-infinite-dimensional, arg1.weakly-infinite-dimensional]
status: lean
lean: TopologyByExample.UniformCone.weaklyInfiniteDimensional
lean_proof: >-
  ⟨fun h k l m ↦ by
    let := h
    let := k
    let := l
    let := m
    exact TopologyByExample.UniformCone.weaklyInfiniteDimensional,
  fun h ↦ by
    let := h
    exact TopologyByExample.UniformCone.weaklyInfiniteDimensional_base⟩
---
## Statement

Let $C(X)$ be the [uniform-height cone](../operators/uniform-cone.md) on $X$.
If $C(X)$ is [weakly infinite-dimensional](../properties/weakly-infinite-dimensional.md),
so is $X$. The converse holds when $X$ is
[$\sigma$-compact](../properties/sigma-compact.md) and
[Hausdorff](../properties/t2.md) and $C(X)$ is
[completely normal](../properties/completely-normal.md).

## Proof

The copy of $X$ at height one is closed in $C(X)$, so it inherits weak
infinite dimension. Conversely, the part of positive height is the
product $X\times(0,1]$, and inherits complete normality from the cone.
The interval is second countable and countable-dimensional, so the
[product theorem](product-weakly-infinite-dimensional-countable-dimensional.md)
applies. The [countable cover theorem](weakly-infinite-dimensional-countable-cover.md)
allows us to add the apex. $\blacksquare$
