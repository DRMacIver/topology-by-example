---
name: Tychonoff cube of weight $2^{\mathfrak{c}}$
aliases: ['Supercontinuum Tychonoff cube']
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.TychonoffCubeTwoToC.nonempty
  - condition: nontrivial
    status: lean
    lean: TopologyByExample.TychonoffCubeTwoToC.nontrivial
lean:
  type: TopologyByExample.TychonoffCubeTwoToC.Space
  module: TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
forms:
  subject: the Tychonoff cube of weight $2^{\mathfrak{c}}$
---
## Definition

Let $I = \mathcal{P}(\mathbb{R})$ be the power set of the real numbers, a set of cardinality $2^{\mathfrak{c}}$, and let $[0, 1]$ be the closed unit interval. The **Tychonoff cube of weight $2^{\mathfrak{c}}$** is the product space $[0, 1]^{I}$ equipped with the Tychonoff product topology.

## Description

The Tychonoff cube $[0, 1]^{I}$ is a [connected](connected.md), [dyadic](dyadic.md) compact Hausdorff space that [contains a copy of $\beta\mathbb{N}$](contains-beta-nat.md) and has [weight exceeding $\mathfrak{c}$](weight-at-most-c.md). Any two of its points are [interchanged by a homeomorphism](bihomogeneous.md), it has a homeomorphism of [infinite order](torsion-homeomorphism-group.md), and it has the [fixed-point property](fixed-point-property.md).
