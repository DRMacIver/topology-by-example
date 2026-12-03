---
name: Countability of compact subsets
status: lean
lean: TopologyByExample.Tangora.countable_of_isCompact
order: 30
---
## Statement

Every compact subset of Tangora's space is countable.

## Proof

Let $K \subseteq \mathbb{R}$ be compact in Tangora's topology. The set $C$ of irrationals is a [closed discrete subspace](../closed-discrete-continuum.md), so $K \cap C$ is closed in $K$ and discrete, hence compact and discrete, and therefore finite. All remaining points of $K$ lie in the countable set $\mathbb{Q}$, so $K$ is countable. $\blacksquare$
