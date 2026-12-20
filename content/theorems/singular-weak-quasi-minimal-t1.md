---
name: Separating weak quasi-minimality from the Toronto property in T₁ spaces
kind: general
concerns:
  properties: [finite, t1, toronto, has-cofinite-topology]
status: lean
lean: TopologyByExample.TorontoStudy.exists_weak_t1_not_toronto
references:
  - {source: matthews-mcmaster-1994, locator: "Problem 1, p. 15", note: "Question about the difference between weak and strong quasi-minimality"}
---
## Statement

Every infinite set $X$ of singular cardinality $\kappa$ admits a
[T₁](../properties/t1.md) topology in which $X$ embeds into every
subspace of size $\kappa$ but is [not Toronto](../properties/toronto.md).

## Proof

Partition $X$ into [smaller infinite blocks](singular-small-infinite-blocks.md)
indexed by $\operatorname{cf}(\kappa)$. Give each block the cofinite
topology and make all blocks open. Singleton complements are open,
so $X$ is T₁. Since $\operatorname{cf}(\kappa)<\kappa$, the
[embedding theorem for sums of cofinite spaces](weak-quasi-minimal-cofinite-sum.md)
applies. Yet [thinning just one block](cofinite-sum-not-toronto.md)
shows that $X$ is not Toronto. $\blacksquare$
