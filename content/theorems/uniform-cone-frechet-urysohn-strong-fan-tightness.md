---
name: Uniform-height cones over Fréchet–Urysohn spaces with countable strong fan tightness
kind: transfer
operator: uniform-cone
clauses:
  - [~arg1.frechet-urysohn, ~arg1.countable-strong-fan-tightness, result.frechet-urysohn]
status: lean
lean: TopologyByExample.FanTightness.frechetUrysohnSpace_uniformCone
lean_proof: "fun h hX ↦ by have := h; exact TopologyByExample.FanTightness.frechetUrysohnSpace_uniformCone hX"
---
## Statement

If $X$ is a [Fréchet–Urysohn](../properties/frechet-urysohn.md) space with [countable strong fan tightness](../properties/countable-strong-fan-tightness.md), then the [uniform-height cone](../operators/uniform-cone.md) $C_u(X)$ is Fréchet–Urysohn.

## Proof

Let $A\subseteq C_u(X)$ and $z\in\overline A$.

*The apex.* The sets of all points of height less than $1/(n+1)$, together with the apex, form a countable neighbourhood base at the apex. If $z$ is the apex, choose a point of $A$ in each of these sets. The chosen points converge to $z$.

*The other points.* The complement of the apex is the open subspace $X\times(0,1]$. The interval $(0,1]$ is metrizable, hence first countable. So this subspace is Fréchet–Urysohn by the theorem on [products of such spaces with first-countable spaces](product-frechet-urysohn-strong-fan-tightness-first-countable.md). If $z$ lies in it, then $z$ is in the closure of the part of $A$ in this subspace, and so it is the limit of a sequence in $A$. $\blacksquare$
