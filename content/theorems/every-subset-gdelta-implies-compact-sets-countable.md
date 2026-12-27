---
name: Compact subsets of Q-spaces are countable
kind: implication
hypotheses: [every-subset-gdelta]
conclusion: compact-sets-countable
status: lean
lean: TopologyByExample.EverySubsetGDelta.all_compact_sets_countable
---
## Statement

Every [Q-space](../properties/every-subset-gdelta.md) has
[only countable compact subsets](../properties/compact-sets-countable.md).

## Proof

Every subset of a compact subspace $K$ is $G_\delta$ in the ambient space
and hence in $K$, by intersecting the defining open sets with $K$.
Thus $K$ is a [countably compact Q-space](countably-compact-every-subset-gdelta-imply-countable.md)
and is countable. $\blacksquare$
