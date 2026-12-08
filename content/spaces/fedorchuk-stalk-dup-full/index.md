---
name: Full stalk duplicate of the connected Fedorchuk compactum
construction: base
requires:
- diamond
conditions:
- condition: nonempty
  status: lean
  lean: TopologyByExample.FedorchukStalkDupFull.nonempty
- condition: nontrivial
  status: lean
  lean: TopologyByExample.FedorchukStalkDupFull.nontrivial
lean:
  type: TopologyByExample.FedorchukStalkDupFull.Space required_pos_diamond
  module: TopologyByExample.Spaces.CompactHausdorffBatch8EfimovDiversity2
references:
- source: handbook-set-theoretic-topology
  locator: Chapter 7 (Roitman) and Chapter 19
forms:
  subject: the full stalk duplicate of the connected Fedorchuk compactum
---
## Definition

Assume [the diamond principle](../../axioms/diamond.md) and let $Y$ be the [connected Fedorchuk compactum](../connected-fedorchuk-compactum/index.md) with basepoint $p_0 \in Y$. Attach a separate copy of $(Y, p_0)$ at every point $x \in Y$ with the Alexandroff-duplicate-style stalk topology, so open neighbourhoods of $x \in Y$ swallow entire stalks over punctured neighbourhoods of $x$.

## Description

This space is [compact](../../properties/compact.md), [Hausdorff](../../properties/t2.md), [connected](../../properties/connected.md), [completely normal](../../properties/completely-normal.md), and [countably tight](../../properties/countable-tightness.md), yet has [weight greater than continuum](../../properties/weight-at-most-c.md), fails the [countable chain condition](../../properties/countable-chain-condition.md), admits [no nontrivial convergent sequence](../../properties/has-nontrivial-convergent-sequence.md), and [does not contain $\beta\mathbb{N}$](../../properties/contains-beta-nat.md).
