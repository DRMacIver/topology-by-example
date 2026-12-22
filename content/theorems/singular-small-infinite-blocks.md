---
name: Small infinite blocks at a singular cardinal
kind: general
concerns:
  properties: [finite]
status: lean
lean: TopologyByExample.TorontoStudy.exists_infinite_small_partition
---
## Statement

If $|X|=\kappa$ is singular, then $X$ can be partitioned into
$\operatorname{cf}(\kappa)$ infinite blocks each of cardinality
strictly less than $\kappa$.

## Proof

Start with a [partition into nonempty smaller blocks](singular-small-partition.md)
$B_i$. Replace each $B_i$ by $B_i\times\mathbb N$. The new blocks are
infinite and remain smaller than $\kappa$ because $\kappa$ is
uncountable. Since $|X\times\mathbb N|=\kappa$, transport the resulting
partition back to $X$ by a bijection. $\blacksquare$
