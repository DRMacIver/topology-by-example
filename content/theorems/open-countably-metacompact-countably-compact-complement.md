---
name: An open countably metacompact part with countably compact complement
kind: general
status: lean
lean: TopologyByExample.countablyMetacompactSpace_of_open_of_countablyCompact_compl
concerns:
  properties: [countably-metacompact, countably-compact]
---
## Statement

If $O$ is an open [countably metacompact](../properties/countably-metacompact.md) subspace of a space $X$ and $X \setminus O$ is [countably compact](../properties/countably-compact.md), then $X$ is countably metacompact.

## Proof

Let $\mathcal{U}$ be a countable open cover of $X$. Because $X \setminus O$ is countably compact, a finite subfamily $\mathcal{F} \subseteq \mathcal{U}$ covers $X \setminus O$. The restricted family $\{U \cap O : U \in \mathcal{U}\}$ is a countable open cover of the countably metacompact subspace $O$, so it has a point-finite refinement $\mathcal{V}$ consisting of subsets open in $O$. Since $O$ is open in $X$, every member of $\mathcal{V}$ is open in $X$.

The union $\mathcal{F} \cup \mathcal{V}$ is an open cover of $X$ refining $\mathcal{U}$. It is point-finite: points in $X \setminus O$ belong only to members of the finite family $\mathcal{F}$, and points in $O$ belong to finitely many members of $\mathcal{V}$ and at most finitely many members of $\mathcal{F}$. Hence $X$ is countably metacompact. $\blacksquare$
