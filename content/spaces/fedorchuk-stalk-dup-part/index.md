---
name: Partial stalk duplicate of the connected Fedorchuk compactum
construction: base
requires:
- diamond
conditions:
- condition: nonempty
  status: lean
  lean: TopologyByExample.FedorchukStalkDupPart.nonempty
- condition: nontrivial
  status: lean
  lean: TopologyByExample.FedorchukStalkDupPart.nontrivial
lean:
  type: TopologyByExample.FedorchukStalkDupPart.Space required_pos_diamond
  module: TopologyByExample.Spaces.CompactHausdorffBatch8EfimovDiversity2
references:
- source: handbook-set-theoretic-topology
  locator: Chapter 7 (Roitman) and Chapter 19
forms:
  subject: the partial stalk duplicate of the connected Fedorchuk compactum
---
## Definition

Assume [the diamond principle](../../axioms/diamond.md) and let $Y$ be the [connected Fedorchuk compactum](../connected-fedorchuk-compactum/index.md) with basepoint $p_0 \in Y$. Fix a subset $S \subseteq Y$ of cardinality $\aleph_1 = \mathfrak{c}$ and attach a stalk copy of $(Y, p_0)$ at each point of $S$ with the stalk-duplicate topology.

## Description

This space is [compact](../../properties/compact.md), [Hausdorff](../../properties/t2.md), [connected](../../properties/connected.md), [completely normal](../../properties/completely-normal.md), of [weight at most continuum](../../properties/weight-at-most-c.md), and [countably tight](../../properties/countable-tightness.md), yet has [cardinality greater than continuum](../../properties/cardinality-at-most-c.md), fails the [countable chain condition](../../properties/countable-chain-condition.md), admits [no nontrivial convergent sequence](../../properties/has-nontrivial-convergent-sequence.md), and [does not contain $\beta\mathbb{N}$](../../properties/contains-beta-nat.md).
