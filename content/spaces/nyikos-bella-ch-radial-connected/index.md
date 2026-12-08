---
name: Reduced cone over the Nyikos–Bella radial space under CH
construction: base
requires:
- ch
conditions:
- condition: nonempty
  status: lean
  lean: TopologyByExample.NyikosBellaChRadialConnected.nonempty
  lean_proof: TopologyByExample.NyikosBellaChRadialConnected.nonempty required_pos_ch
- condition: nontrivial
  status: lean
  lean: TopologyByExample.NyikosBellaChRadialConnected.nontrivial
  lean_proof: TopologyByExample.NyikosBellaChRadialConnected.nontrivial required_pos_ch
lean:
  type: TopologyByExample.NyikosBellaChRadialConnected.Space required_pos_ch
  module: TopologyByExample.Spaces.CompactHausdorffBatch8QuickWins
references:
- source: encyclopedia-general-topology
  locator: Radial and pseudoradial spaces
forms:
  subject: the reduced cone over the Nyikos–Bella radial space under CH
---
## Definition

Assume [the continuum hypothesis](../../axioms/ch.md) and let $L$ be the locally compact scattered space whose one-point compactification is the [Nyikos–Bella radial scattered compactum](../nyikos-bella-ch-radial/index.md). The **reduced cone over $L$** is the one-point compactification $\alpha(L \times (0, 1])$ obtained by collapsing both the cone boundary $L \times \{0\}$ and infinity into a single apex point.

## Description

This space is [compact](../../properties/compact.md), [Hausdorff](../../properties/t2.md), [connected](../../properties/connected.md), [separable](../../properties/separable.md), [radial](../../properties/radial.md), of [cardinality at most continuum](../../properties/cardinality-at-most-c.md), and of [weight at most continuum](../../properties/weight-at-most-c.md), yet is [not countably tight](../../properties/countable-tightness.md) and [not completely normal](../../properties/completely-normal.md).
