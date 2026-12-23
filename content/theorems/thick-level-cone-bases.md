---
name: Bases and countable tightness of thick level cones
kind: transfer
operator: thick-level-cone
clauses:
  - [~arg1.first-countable, result.first-countable]
  - [~result.first-countable, arg1.first-countable]
  - [~arg1.second-countable, result.second-countable]
  - [~result.second-countable, arg1.second-countable]
  - [~arg1.sigma-locally-finite-base, result.sigma-locally-finite-base]
  - [~result.sigma-locally-finite-base, arg1.sigma-locally-finite-base]
  - [~arg1.countable-tightness, result.countable-tightness]
  - [~result.countable-tightness, arg1.countable-tightness]
status: lean
lean: TopologyByExample.LevelCone.sigmaLocallyFiniteBase_iff
lean_proof: "⟨(TopologyByExample.LevelCone.firstCountableTopology_iff (L := TopologyByExample.ThickLevels) (X := X)).2, (TopologyByExample.LevelCone.firstCountableTopology_iff (L := TopologyByExample.ThickLevels) (X := X)).1, (TopologyByExample.LevelCone.secondCountableTopology_iff (L := TopologyByExample.ThickLevels) (X := X)).2, (TopologyByExample.LevelCone.secondCountableTopology_iff (L := TopologyByExample.ThickLevels) (X := X)).1, (TopologyByExample.LevelCone.sigmaLocallyFiniteBase_iff (L := TopologyByExample.ThickLevels) (X := X)).2, (TopologyByExample.LevelCone.sigmaLocallyFiniteBase_iff (L := TopologyByExample.ThickLevels) (X := X)).1, (TopologyByExample.LevelCone.countablyTightSpace_iff (L := TopologyByExample.ThickLevels) (X := X)).2, (TopologyByExample.LevelCone.countablyTightSpace_iff (L := TopologyByExample.ThickLevels) (X := X)).1⟩"
---
## Statement

The [thick level cone](../operators/thick-level-cone.md) over $X$ is [first countable](../properties/first-countable.md), is [second countable](../properties/second-countable.md), has a [σ-locally finite base](../properties/sigma-locally-finite-base.md) or is [countably tight](../properties/countable-tightness.md) if and only if $X$ has the same property.

## Proof

All four properties pass to subspaces, and $X\times\{y\}$ is a copy of $X$.

Conversely, the space $S^+$ is second countable. If $X$ is first countable or second countable, so is $X\times S^+$. If $X$ is countably tight, so is $X\times S^+$, by the theorem on [products with first-countable spaces](product-countable-tightness-first-countable.md). The apex has a countable neighbourhood base, and $X\times S^+$ is open. This gives the claim for these three properties.

Suppose that $X$ has a σ-locally finite base. Then the product $X\times S^+$ has a [σ-locally finite base](product-sigma-locally-finite-base.md) $\bigcup_n\mathcal B_n$ with each $\mathcal B_n$ locally finite. For $m\in\mathbb N$ let $\mathcal B_{n,m}$ consist of the sets $B\cap\{(x,y):\ell(y)\le 2m\}$ with $B\in\mathcal B_n$, which are open. The family $\mathcal B_{n,m}$ is locally finite in $X\times S^+$, and the neighbourhood of the apex given by the levels from $2m+2$ on meets none of its members. So it is locally finite in $\Lambda^+(X)$. These families, with the countably many basic neighbourhoods of the apex, form a σ-locally finite base. $\blacksquare$
