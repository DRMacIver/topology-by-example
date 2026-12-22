---
name: 'Ordinal spaces have countable extent'
kind: implication
hypotheses: [ordinal-space]
conclusion: countable-extent
status: lean
lean: TopologyByExample.OrdinalTopologySpace.countableExtent
---
## Statement

Ordinal spaces have countable extent.

## Proof

Let $D$ be a closed discrete subspace. For each $x\in D$, the set
$D\cap[0,x]$ is a closed discrete subspace of a
[compact initial segment](ordinal-space-implies-compact-open-basis.md),
so it is finite. Its size strictly increases with $x\in D$, giving an
injection of $D$ into $\mathbb N$ even when $D$ is unbounded.
Thus $D$ is countable. In particular, a
[discrete ordinal space is countable](discrete-countable-extent-implies-countable.md). $\blacksquare$
