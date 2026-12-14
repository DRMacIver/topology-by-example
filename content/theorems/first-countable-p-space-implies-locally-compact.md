---
name: Every first-countable P-space is locally compact
kind: implication
hypotheses: [first-countable, p-space]
conclusion: locally-compact
status: lean
lean: TopologyByExample.firstCountable_pSpace_locallyCompactSpace
---
## Statement

Every [first-countable](../properties/first-countable.md) [P-space](../properties/p-space.md) is [locally compact](../properties/locally-compact.md).

## Proof

Every first-countable P-space is Alexandrov, so each point $x \in X$ has a smallest open neighbourhood $M_x$ contained in every open neighbourhood of $x$. In particular, any open cover of $M_x$ has a member containing $x$ and hence containing all of $M_x$, so $M_x$ is compact. Thus $\{M_x\}$ is a compact neighbourhood basis at $x$. $\blacksquare$
