---
name: A countable network survives cocountable coarsening
kind: transfer
operator: cocountable-coarsening
clauses:
  - [~arg1.countable-network, result.countable-network]
status: lean
lean: TopologyByExample.CocountableAt.countableNetwork
lean_proof: "fun h ↦ by let := h; exact (TopologyByExample.CocountableAt.countableNetwork (p := Classical.choice))"
---
## Statement

If $X$ has a [countable network](../properties/countable-network.md),
so does the [cocountable coarsening](../operators/cocountable-coarsening.md)
$\mathcal{C}(X)$.

## Proof

The same network works since each open neighbourhood in $\mathcal{C}(X)$
is an open neighbourhood in $X$. $\blacksquare$
