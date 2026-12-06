---
name: Compact supercontinuum star
aliases: ['Compact $2^{\mathfrak{c}}$-star']
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.CompactSupercontinuumStar.nonempty
  - condition: nontrivial
    status: lean
    lean: TopologyByExample.CompactSupercontinuumStar.nontrivial
lean:
  type: TopologyByExample.CompactSupercontinuumStar.Space
  module: TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
forms:
  subject: the compact supercontinuum star
---
## Definition

Let $D = \mathcal{P}(\mathbb{R})$ carry the discrete topology (so $|D| = 2^{\mathfrak{c}}$) and let $J = [0, 1)$ carry the Euclidean subspace topology. Put $Y = D \times J$ with the product topology. The **compact supercontinuum star** is the Alexandroff one-point compactification $X = Y \cup \{\infty\}$ of $Y$.

## Description

The compact supercontinuum star is a [connected](connected.md), [Eberlein compact](eberlein-compact.md), [hereditarily paracompact](hereditarily-paracompact.md) space whose [weight exceeds $\mathfrak{c}$](weight-at-most-c.md) because it contains $2^{\mathfrak{c}}$ pairwise disjoint open spikes.
