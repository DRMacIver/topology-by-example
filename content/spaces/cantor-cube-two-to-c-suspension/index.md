---
name: Suspension of the Cantor cube of weight $2^{\mathfrak c}$
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.CantorFan.Space (Set ℝ) true
  module: TopologyByExample.Spaces.CantorFanExamples
forms:
  subject: the suspension of the Cantor cube of weight $2^{\mathfrak c}$
---
## Definition

Let $J=\mathcal P(\mathbb R)$ and let $B$ be the
[Cantor cube of weight $2^{\mathfrak c}$](../cantor-cube-two-to-c/index.md).
Write $B=\{0,1\}^J$ with its product topology.
Put $w(t)=t(1-t)$. Take the image of
$$
 B\times [0,1]\longrightarrow [0,1]\times\mathbb R^J,
 \qquad (b,t)\longmapsto (t,w(t)b)
$$
with the subspace topology. Call $t$ the *height*.
The entire level of height zero collapses to one point, and the
entire level of height one to another. These points are the *poles*.
All other levels are copies of $B$.

## Description

This [compact](compact.md) [connected](connected.md) space is
[nonmetrizable](metrizable.md) and has
[finitely many homeomorphism orbits](finitely-many-orbits.md).
