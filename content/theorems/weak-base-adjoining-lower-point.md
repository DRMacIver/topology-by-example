---
name: 'Adding a point below a subset preserves weak first countability'
kind: general
concerns:
  properties: [weakly-first-countable]
status: lean
lean: TopologyByExample.UnderSet.weak
---
## Statement

Let $D$ be any subset of a [weakly first countable](../properties/weakly-first-countable.md)
space $X$. Give $X\cup\{p\}$, where $p\notin X$, the open sets of $X$
together with $\{p\}\cup U$ for $U$ open in $X$ and containing $D$.
The new space is weakly first countable.

## Proof

Keep the weak base on the open subspace $X$. At $p$ use the single
set $\{p\}\cup D$, repeated at every index. The weak base condition
at the old points tests openness of the trace on $X$. The condition
at $p$ says exactly that a set containing $p$ contains $D$ as well.
$\blacksquare$
