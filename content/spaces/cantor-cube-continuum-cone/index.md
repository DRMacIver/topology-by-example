---
name: Cone over the Cantor cube of weight $\mathfrak c$
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.CantorFan.Space ℝ false
  module: TopologyByExample.Spaces.CantorFanExamples
forms:
  subject: the cone over the Cantor cube of weight $\mathfrak c$
---
## Definition

Let $J=\mathbb R$ and let $B$ be the
[Cantor cube of weight $\mathfrak c$](../cantor-cube-continuum/index.md).
Write $B=\{0,1\}^J$ with its product topology.
Put $w(t)=t$. Take the image of
$$
 B\times [0,1]\longrightarrow [0,1]\times\mathbb R^J,
 \qquad (b,t)\longmapsto (t,w(t)b)
$$
with the subspace topology. Call $t$ the *height*.
The entire level of height zero collapses to a single *pole*.
All other levels are copies of $B$.

## Description

This [compact](compact.md) [connected](connected.md) space is
[nonmetrizable](metrizable.md) and has
[finitely many homeomorphism orbits](finitely-many-orbits.md).
Sliding to the pole [contracts the cone](contractible.md).
The pole is the [only point with a connected neighbourhood basis](results/connected-neighbourhoods.md).
Every [continuous self-map has a fixed point](fixed-point-property.md).
