---
name: Countable compacta from meeting large closed sets
kind: general
concerns: {properties: [compact-sets-countable]}
status: lean
lean: TopologyByExample.RealBernstein.Hits.compactSetsCountable
---
## Statement

If $\mathbb R\setminus S$ meets every uncountable closed subset
of $\mathbb R$, then $S$ has [only countable compact subsets](../properties/compact-sets-countable.md).

## Proof

A compact subset of $S$ is closed in the line and disjoint from
$\mathbb R\setminus S$. $\blacksquare$
