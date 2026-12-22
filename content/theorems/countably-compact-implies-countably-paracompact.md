---
name: Countably compact spaces are countably paracompact
kind: implication
hypotheses: [countably-compact]
conclusion: countably-paracompact
status: lean
lean: TopologyByExample.CountablyParacompactSpace.of_countablyCompactSpace
cross_ids:
  pi-base: [T000017]
---
## Statement

Every [countably compact](../properties/countably-compact.md) space is
[countably paracompact](../properties/countably-paracompact.md).

## Proof

Let $\mathcal{U}$ be a countable open cover of a countably compact space $X$. It
has a finite subcover $\mathcal{V}$. It is an open cover of $X$ refining
$\mathcal{U}$, and it is locally finite, since $X$ is a neighbourhood of every
point and meets only the finitely many members of $\mathcal{V}$.
$\blacksquare$
