---
name: Covering properties of thin level cones
kind: transfer
operator: thin-level-cone
clauses:
  - [~arg1.lindelof, result.lindelof]
  - [~result.lindelof, arg1.lindelof]
  - [~arg1.sigma-compact, result.sigma-compact]
  - [~result.sigma-compact, arg1.sigma-compact]
  - [~arg1.metacompact, result.metacompact]
  - [~result.metacompact, arg1.metacompact]
  - [~arg1.countably-metacompact, result.countably-metacompact]
  - [~result.countably-metacompact, arg1.countably-metacompact]
status: lean
lean: TopologyByExample.LevelCone.metacompactSpace_iff
lean_proof: "⟨(TopologyByExample.LevelCone.lindelofSpace_iff (L := TopologyByExample.ThinLevels) (X := X)).2, (TopologyByExample.LevelCone.lindelofSpace_iff (L := TopologyByExample.ThinLevels) (X := X)).1, (TopologyByExample.LevelCone.sigmaCompactSpace_iff (L := TopologyByExample.ThinLevels) (X := X)).2, (TopologyByExample.LevelCone.sigmaCompactSpace_iff (L := TopologyByExample.ThinLevels) (X := X)).1, (TopologyByExample.LevelCone.metacompactSpace_iff (L := TopologyByExample.ThinLevels) (X := X)).2, (TopologyByExample.LevelCone.metacompactSpace_iff (L := TopologyByExample.ThinLevels) (X := X)).1, (TopologyByExample.LevelCone.countablyMetacompactSpace_iff (L := TopologyByExample.ThinLevels) (X := X)).2, (TopologyByExample.LevelCone.countablyMetacompactSpace_iff (L := TopologyByExample.ThinLevels) (X := X)).1⟩"
---
## Statement

The [thin level cone](../operators/thin-level-cone.md) over $X$ is [Lindelöf](../properties/lindelof.md), [σ-compact](../properties/sigma-compact.md), [metacompact](../properties/metacompact.md) or [countably metacompact](../properties/countably-metacompact.md) if and only if $X$ has the same property.

## Proof

All four properties pass to closed subspaces, and $X\times\{y\}$ is a closed copy of $X$.

Since $S$ is countable, $\Lambda(X)$ is the union of the apex and countably many copies of $X$. So it is Lindelöf or σ-compact if $X$ is.

Suppose that $X$ is metacompact, and let $\mathcal U$ be an open cover of $\Lambda(X)$. Let $y_0,y_1,\dots$ be the points of $S$ without repetition, and let $S_k=S\setminus\{y_0,\dots,y_{k-1}\}$, which is open. The sets $\{x:(x,y_k)\in U\}$ with $U\in\mathcal U$ cover $X$. So there is a point-finite open cover $\mathcal V_k$ of $X$ and, for each $V\in\mathcal V_k$, a set $U_V\in\mathcal U$ with $V\times\{y_k\}\subseteq U_V$. The sets $(V\times S_k)\cap U_V$ with $k\in\mathbb N$ and $V\in\mathcal V_k$ are open and cover $X\times S$. A point $(x,y_j)$ is in such a set only if $k\le j$ and $x\in V$, so in only finitely many of them. With one member of $\mathcal U$ that contains the apex they form a point-finite open refinement of $\mathcal U$. The same argument, for countable covers $\mathcal U$, applies to countable metacompactness. $\blacksquare$
