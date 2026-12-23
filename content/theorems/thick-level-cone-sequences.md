---
name: Sequential properties of thick level cones
kind: transfer
operator: thick-level-cone
clauses:
  - [~arg1.frechet-urysohn, ~arg1.countable-strong-fan-tightness, result.frechet-urysohn]
  - [~result.frechet-urysohn, arg1.frechet-urysohn]
  - [~result.sequential, arg1.sequential]
status: lean
lean: TopologyByExample.LevelCone.frechetUrysohnSpace
lean_proof: "⟨fun h hX ↦ by have := h; exact TopologyByExample.LevelCone.frechetUrysohnSpace (L := TopologyByExample.ThickLevels) (X := X) hX, fun h ↦ by have := h; exact TopologyByExample.LevelCone.frechetUrysohnSpace_of_cone (L := TopologyByExample.ThickLevels) (X := X), fun h ↦ by have := h; exact TopologyByExample.LevelCone.sequentialSpace_of_cone (L := TopologyByExample.ThickLevels) (X := X)⟩"
---
## Statement

If $X$ is a [Fréchet–Urysohn](../properties/frechet-urysohn.md) space with [countable strong fan tightness](../properties/countable-strong-fan-tightness.md), then the [thick level cone](../operators/thick-level-cone.md) $\Lambda^+(X)$ is Fréchet–Urysohn. Conversely, $X$ is Fréchet–Urysohn if $\Lambda^+(X)$ is, and $X$ is [sequential](../properties/sequential.md) if $\Lambda^+(X)$ is.

## Proof

Let $A\subseteq \Lambda^+(X)$ and $z\in\overline A$. If $z$ is the apex, choose a point of $A$ in each set of a decreasing countable neighbourhood base at $z$. These points converge to $z$. Otherwise $z$ is in the open subspace $X\times S^+$. This subspace is Fréchet–Urysohn by the theorem on [products with first-countable spaces](product-frechet-urysohn-strong-fan-tightness-first-countable.md), and so $z$ is the limit of a sequence in $A$.

For the converse statements, note that $X\times\{y\}$ is a closed copy of $X$. The Fréchet–Urysohn property passes to subspaces, and sequentiality passes to closed subspaces. $\blacksquare$
