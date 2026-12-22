---
name: Cocountable coarsenings preserve countable dimension
kind: transfer
operator: cocountable-coarsening
clauses:
  - [~arg1.metrizable, ~arg1.countable-dimensional, result.countable-dimensional]
status: lean
lean: TopologyByExample.CocountableAt.countableDimensional
lean_proof: "fun h k ↦ by let := h; let := k; exact (TopologyByExample.CocountableAt.countableDimensional (p := Classical.choice))"
---
## Statement

If $X$ is [metrizable](../properties/metrizable.md) and
[countable-dimensional](../properties/countable-dimensional.md), then its
[cocountable coarsening](../operators/cocountable-coarsening.md) $\mathcal{C}(X)$ is countable-dimensional.

## Proof

If $X$ is empty, so is $\mathcal{C}(X)$, and there is nothing to prove. Otherwise let $p$ be the chosen point.
Write $X$ as a union of zero-dimensional subspaces $A_0,A_1,\ldots$. The set $X\setminus\{p\}$ is open in both spaces and carries the same
topology in both. So each $A_n\setminus\{p\}$, as a subspace of $A_n$, is a zero-dimensional subspace
of $\mathcal{C}(X)$. These sets and the zero-dimensional subspace $\{p\}$ cover $\mathcal{C}(X)$. $\blacksquare$
