---
name: Every locally relatively compact ultraconnected space is compact
kind: implication
hypotheses: [locally-relatively-compact, ultraconnected]
conclusion: compact
status: lean
lean: TopologyByExample.SizeThreeGapResolutions.compactSpace_of_locallyRelativelyCompact_ultraconnected
---
## Statement

Every [locally relatively compact](../properties/locally-relatively-compact.md), [ultraconnected](../properties/ultraconnected.md) space is [compact](../properties/compact.md).

## Proof

If $X$ is empty, it is compact. Otherwise choose $x \in X$ and an open neighbourhood $U$ of $x$ whose closure $\overline{U}$ is compact. Given any open cover $\{V_i\}_{i \in I}$ of $X$, extract a finite subcollection $\{V_i\}_{i \in F}$ covering $\overline{U}$. The complement $K = X \setminus \bigcup_{i \in F} V_i$ is closed and disjoint from the nonempty closed set $\overline{U}$; by ultraconnectedness, $K$ must be empty, so $\{V_i\}_{i \in F}$ covers $X$. $\blacksquare$
