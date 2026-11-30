---
name: Compact spaces are paracompact
kind: implication
hypotheses: [compact]
conclusion: paracompact
status: lean
lean: TopologyByExample.paracompactSpace_of_compactSpace
cross_ids:
  pi-base: [T000013, T000343]
---
## Statement

Every [compact](../properties/compact.md) space is
[paracompact](../properties/paracompact.md).

## Proof

Let $\mathcal{U}$ be an open cover of a compact space $X$, and let $\mathcal{V}$
be a finite subcover. It is an open cover of $X$ refining $\mathcal{U}$, and it is
locally finite, since $X$ is a neighbourhood of every point and meets only the
finitely many members of $\mathcal{V}$. $\blacksquare$
