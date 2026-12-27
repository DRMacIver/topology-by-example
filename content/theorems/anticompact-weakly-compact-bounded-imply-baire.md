---
name: 'Anticompact weakly compact-bounded spaces are Baire'
kind: implication
hypotheses: [anticompact, weakly-compact-bounded]
conclusion: baire
status: lean
lean: TopologyByExample.WeaklyCompactBoundedSpace.baire
---
## Statement

Every [anticompact](../properties/anticompact.md)
[weakly compact-bounded](../properties/weakly-compact-bounded.md)
space is [Baire](../properties/baire.md).

## Proof

Let $D_n$ be dense open sets and $U$ a nonempty open set.
The sets $V_n=U\cap\bigcap_{i<n}D_i$ are open and nonempty.
Some point belongs to [infinitely many of them](anticompact-weakly-compact-bounded-recurring-point.md),
hence to all of them since the sequence is decreasing.
Thus $U$ meets $\bigcap_n D_n$. $\blacksquare$
