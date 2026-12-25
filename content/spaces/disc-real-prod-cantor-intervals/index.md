---
name: Discrete line times closed middle-thirds intervals
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.DiscRealProdCantorIntervals.Space
  module: TopologyByExample.Spaces.FrontierSpaces4
forms:
  subject: the product of the discrete real line with the union of closed middle-thirds intervals
---
## Definition

For each finite binary word $w \in \{0, 1\}^*$, let $f_w : \mathbb{R} \to \mathbb{R}$ be the composition of the affine contractions $x \mapsto x / 3$ (for $0$) and $x \mapsto (2 + x) / 3$ (for $1$), and let $I_w = f_w([\tfrac{1}{3}, \tfrac{2}{3}])$ be the corresponding closed middle-thirds interval of the Cantor set (with $f_{\varepsilon}$ the identity for the empty word $\varepsilon$). Put $Y = \bigcup_{w \in \{0, 1\}^*} I_w$ with the subspace topology from $\mathbb{R}$, and take the product $X = \mathbb{R}_{\mathrm{disc}} \times Y$, where $\mathbb{R}_{\mathrm{disc}}$ carries the discrete topology.

## Description

This space is a [generalised ordered space](go-space.md) and admits a [separable metrizable compression](separable-compression.md), but is [not Lindelöf](lindelof.md) and does not admit an [H-space structure](h-space.md).