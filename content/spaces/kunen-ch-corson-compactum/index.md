---
name: Kunen’s Corson compactum
construction: base
requires: [ch]
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.KunenChCorson.nonempty
  - condition: nontrivial
    status: lean
    lean: TopologyByExample.KunenChCorson.nontrivial
lean:
  type: TopologyByExample.KunenChCorson.Space required_pos_ch
  module: TopologyByExample.Spaces.CompactHausdorffBatch6ChCorson
references:
  - source: handbook-set-theoretic-topology
    locator: Chapter 22 (Gardner and Pfeffer), §5.10
  - source: encyclopedia-general-topology
    locator: Corson compacta
forms:
  subject: Kunen’s Corson compactum
---
## Definition

Assume [the continuum hypothesis](../../axioms/ch.md). By transfinite recursion along $\omega_1$, construct closed subspaces $Y_\alpha \subseteq \{0, 1\}^{\mathbb{N}} \times \{0, 1\}^\alpha$ equipped with strictly positive coherent finitely additive probability contents $
u_\alpha$ on their clopen algebras, splitting at stage $\alpha$ along a positive-measure closed set avoiding all earlier scheduled closed null sets (which under $\mathrm{CH}$ enumerate all closed null sets depending on countably many coordinates, including all Cantor fibres). **This Corson compactum** is the resulting closed subspace $X = Y_{\omega_1} \subseteq \{0, 1\}^{\mathbb{N}} \times \{0, 1\}^{\omega_1}$.

## Description

This space is [compact](../../properties/compact.md), [Hausdorff](../../properties/t2.md), [zero-dimensional](../../properties/zero-dimensional.md), [Corson compact](../../properties/corson-compact.md), [perfectly normal](../../properties/perfectly-normal.md), [hereditarily paracompact](../../properties/hereditarily-paracompact.md), and satisfies the [countable chain condition](../../properties/countable-chain-condition.md), yet it is [not separable](../../properties/separable.md), [not metrizable](../../properties/metrizable.md), and [not linearly orderable](../../properties/linearly-orderable.md).
