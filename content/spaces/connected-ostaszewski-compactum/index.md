---
name: Connected Ostaszewski compactum under diamond
construction: base
requires:
- diamond
conditions:
- condition: nonempty
  status: lean
  lean: TopologyByExample.ConnectedOstaszewski.instNonempty
  lean_proof: TopologyByExample.ConnectedOstaszewski.instNonempty required_pos_diamond
- condition: nontrivial
  status: lean
  lean: TopologyByExample.ConnectedOstaszewski.instNontrivial
  lean_proof: TopologyByExample.ConnectedOstaszewski.instNontrivial required_pos_diamond
lean:
  type: TopologyByExample.ConnectedOstaszewski.Space required_pos_diamond
  module: TopologyByExample.Spaces.CompactHausdorffBatch8ConnectedOstaszewski
references:
- source: handbook-set-theoretic-topology
  locator: Chapter 7 (Roitman) and Chapter 14 (Nyikos)
- source: encyclopedia-general-topology
  locator: Ostaszewski’s space
forms:
  subject: the connected Ostaszewski compactum under diamond
---
## Definition

Assume [the diamond principle](../../axioms/diamond.md). Inside $[0, 1]^{\omega_1}$, construct a transfinite inverse limit by splitting only the constant-zero point $\infty$ at each positive stage $\alpha < \omega_1$ into an arc $[0, 1]$ via continuous piecewise-linear radial maps guided by a diamond sequence, so that every subset accumulating at $\infty$ contains a countable subset whose closure absorbs a co-countable tail around $\infty$.

## Description

This space is [compact](../../properties/compact.md), [Hausdorff](../../properties/t2.md), [connected](../../properties/connected.md), [completely normal](../../properties/completely-normal.md), [hereditarily separable](../../properties/hereditarily-separable.md), [countably tight](../../properties/countable-tightness.md), [sequentially compact](../../properties/sequentially-compact.md), of [cardinality at most continuum](../../properties/cardinality-at-most-c.md), and of [weight at most continuum](../../properties/weight-at-most-c.md), yet is [not sequential](../../properties/sequential.md) and [not radial](../../properties/radial.md).
