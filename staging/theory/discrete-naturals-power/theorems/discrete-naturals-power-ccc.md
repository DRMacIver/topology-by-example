---
name: Every power of the discrete naturals satisfies the countable chain condition
kind: general
status: lean
lean: TopologyByExample.DiscreteNaturalsPower.countableChainCondition
concerns:
  properties: [countable-chain-condition]
---
## Statement

For every index set $J$, the product $\mathbb N^J$ of discrete copies of
$\mathbb N$ satisfies the countable chain condition.

## Proof

Suppose there is an uncountable disjoint family of nonempty open sets. Inside
each member choose a nonempty basic cylinder, described by a finite set of
coordinate-value pairs. Apply the [finite-kernel lemma](finite-support-kernel.md)
to these finite sets, obtaining a kernel $R$.

Choose one cylinder $U$ containing the kernel requirements, and let $F$ be its
finite coordinate set. Choose a different cylinder $V$ whose requirements
outside $R$ avoid the countable set $F\times\mathbb N$. Every coordinate
restricted by both cylinders therefore has its value in $V$ prescribed by $R$,
and hence has the same value in $U$. Their finite requirements are compatible.
Extend them to a function on $J$; this function belongs to both cylinders,
contradicting disjointness. $\blacksquare$
