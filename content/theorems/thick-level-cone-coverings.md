---
name: Covering properties of thick level cones
kind: transfer
operator: thick-level-cone
clauses:
  - [~arg1.second-countable, result.lindelof]
  - [~arg1.sigma-compact, result.lindelof]
  - [~result.lindelof, arg1.lindelof]
  - [~result.sigma-compact]
  - [~arg1.metrizable, result.metacompact]
  - [~arg1.t1, ~arg1.countable, result.metacompact]
  - [~result.metacompact, arg1.metacompact]
  - [~result.countably-metacompact, arg1.countably-metacompact]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.LevelCone.lindelofSpace_of_sigmaCompactSpace
lean_proof: "⟨fun h ↦ by have := h; have := (TopologyByExample.LevelCone.secondCountableTopology_iff (L := TopologyByExample.ThickLevels) (X := X)).2 h; infer_instance, fun h ↦ by have := h; exact TopologyByExample.LevelCone.lindelofSpace_of_sigmaCompactSpace (L := TopologyByExample.ThickLevels) (X := X), fun h ↦ by have := h; exact TopologyByExample.LevelCone.lindelofSpace_of_cone (L := TopologyByExample.ThickLevels) (X := X), TopologyByExample.ThickLevels.not_sigmaCompactSpace_cone (X := X), fun h ↦ by have := h; exact TopologyByExample.ThickLevels.metacompactSpace_cone_of_metrizableSpace, fun h h2 ↦ by have := h; have := h2; exact TopologyByExample.ThickLevels.metacompactSpace_cone_of_countable, fun h ↦ by have := h; exact TopologyByExample.LevelCone.metacompactSpace_of_cone (L := TopologyByExample.ThickLevels) (X := X), fun h ↦ by have := h; exact TopologyByExample.LevelCone.countablyMetacompactSpace_of_cone (L := TopologyByExample.ThickLevels) (X := X)⟩"
---
## Statement

The [thick level cone](../operators/thick-level-cone.md) $\Lambda^+(X)$ is [Lindelöf](../properties/lindelof.md) if $X$ is [second countable](../properties/second-countable.md) or [σ-compact](../properties/sigma-compact.md). It is not σ-compact if $X$ is nonempty. It is [metacompact](../properties/metacompact.md) if $X$ is [metrizable](../properties/metrizable.md) or if $X$ is a [countable](../properties/countable.md) [T₁ space](../properties/t1.md). Conversely, if $\Lambda^+(X)$ is Lindelöf, metacompact or [countably metacompact](../properties/countably-metacompact.md), then $X$ has the same property.

## Proof

The converse statements hold because $X\times\{y\}$ is a closed copy of $X$.

*The Lindelöf property.* If $X$ is second countable, so is $\Lambda^+(X)$, by the theorem on [bases](thick-level-cone-bases.md), and [second-countable spaces are Lindelöf](second-countable-implies-lindelof.md). In particular $S^+$ is Lindelöf. If $X$ is the union of compact sets $K_0,K_1,\dots$, then each [product $K_n\times S^+$ is Lindelöf](product-lindelof-compact-factor.md), and so is their union $X\times S^+$. Adding the apex does not change this.

*The failure of σ-compactness.* Let $X$ be nonempty, and suppose that $\Lambda^+(X)$ is the union of compact sets $K_0,K_1,\dots$. For each $n$ the points $(x,y)$ with $\ell(y)<2n$ form a closed set $F_n$, since its complement is a basic neighbourhood of the apex. So the sets $K_m\cap F_n$ are compact subsets of $X\times S^+$, and their projections to $S^+$ are compact and cover $S^+$. These projections are also compact for the topology of pointwise convergence. But the space $\mathbb N^{\mathbb N}$ of all sequences with this topology is not σ-compact. For if $C_0,C_1,\dots$ are compact subsets, then the values $y_m$ with $y\in C_m$ are bounded by some $b_m$, and the sequence $(b_m+1)_m$ is in none of these sets.

*Metacompactness.* An open cover $\mathcal U$ of $\Lambda^+(X)$ has a point-finite open refinement if the sets $U\cap(X\times S^+)$ with $U\in\mathcal U$ have one in $X\times S^+$: add one member of $\mathcal U$ that contains the apex. So it is enough to show that $X\times S^+$ is metacompact.

Let $X$ be metrizable, let $\mathcal U$ be an open cover of $X\times S^+$, and let $B$ be the set of all sequences with the metrizable topology of pointwise convergence. For $i\in\mathbb N$ let $N_i\subseteq S^+$ be the open set of all points of level $i$ if $i$ is even, and of the levels $i-1$, $i$ and $i+1$ if $i$ is odd. Let $\mathcal G_i$ consist of all open sets $G$ of $X\times B$ such that $G\cap(X\times N_i)$ is contained in a member of $\mathcal U$. By the definition of the neighbourhoods, $\bigcup\mathcal G_i$ contains all points $(x,y)$ with $\ell(y)=i$. An open subspace of $X\times B$ is metrizable, hence [paracompact](metrizable-implies-paracompact.md) and [metacompact](paracompact-implies-metacompact.md). So $\mathcal G_i$ has a point-finite open refinement $\mathcal W_i$ with the same union. The sets $W\cap(X\times N_i)$ with $W\in\mathcal W_i$ and $i\in\mathbb N$ cover $X\times S^+$ and refine $\mathcal U$. A point $(x,y)$ is in finitely many of them, because $y\in N_i$ only for $i\le\ell(y)+1$.

In particular, for a one-point space $X$ this shows that $S^+$ is metacompact. Now let $X$ be a countable T₁ space with the points $x_0,x_1,\dots$ without repetition. Let $O_k=X\setminus\{x_0,\dots,x_{k-1}\}$. Given an open cover $\mathcal U$ of $X\times S^+$, choose for each $k$ a point-finite open cover $\mathcal V_k$ of $S^+$ and, for each $V\in\mathcal V_k$, a set $U_V\in\mathcal U$ with $\{x_k\}\times V\subseteq U_V$. The sets $(O_k\times V)\cap U_V$ form a point-finite open refinement of $\mathcal U$, since $x_j\in O_k$ only for $k\le j$. $\blacksquare$
