---
name: 'A countable $\pi$-base from the cofinite layer'
kind: transfer
operator: countable-cofinite-layer
clauses:
  - [result.countable-pi-weight]
status: lean
lean: TopologyByExample.CofiniteLayer.countablePiWeight
---
## Statement

Every [countable cofinite layer extension](../operators/countable-cofinite-layer.md)
has [countable $\pi$-weight](../properties/countable-pi-weight.md).

## Proof

Enumerate the added layer as $D=\{d_n:n\in\mathbb N\}$. The tails
$T_n=\{d_k:k\ge n\}$ are open and nonempty. Every nonempty open set
misses only finitely many points of $D$, so it contains some $T_n$.
$\blacksquare$
