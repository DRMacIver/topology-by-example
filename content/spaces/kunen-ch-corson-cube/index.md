---
name: Cube of Kunen’s Corson compactum
construction: base
requires: [ch]
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.KunenChCorsonCube.nonempty
  - condition: nontrivial
    status: lean
    lean: TopologyByExample.KunenChCorsonCube.nontrivial
lean:
  type: TopologyByExample.KunenChCorsonCube.Space required_pos_ch
  module: TopologyByExample.Spaces.CompactHausdorffBatch7ChCorsonVariants
references:
  - source: handbook-set-theoretic-topology
    locator: Chapter 22 (Gardner and Pfeffer), §5.10
  - source: encyclopedia-general-topology
    locator: Corson compacta
forms:
  subject: the cube of Kunen’s Corson compactum
---
## Definition

Assume [the continuum hypothesis](../../axioms/ch.md) and let $K$ be [the ccc Corson compactum under CH](../kunen-ch-corson-compactum/index.md). **This space** is the threefold product $K \times K \times K$.

## Description

This space is [compact](../../properties/compact.md), [Hausdorff](../../properties/t2.md), [zero-dimensional](../../properties/zero-dimensional.md), [first countable](../../properties/first-countable.md), [Corson compact](../../properties/corson-compact.md), of [weight at most continuum](../../properties/weight-at-most-c.md), and satisfies the [countable chain condition](../../properties/countable-chain-condition.md), yet is [not separable](../../properties/separable.md) and [not completely normal](../../properties/completely-normal.md).
