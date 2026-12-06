---
name: Connected Eberlein comb
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.ConnectedEberleinComb.nonempty
  - condition: nontrivial
    status: lean
    lean: TopologyByExample.ConnectedEberleinComb.nontrivial
lean:
  type: TopologyByExample.ConnectedEberleinComb.Space
  module: TopologyByExample.Spaces.CompactHausdorffBatch6ZfcEdF
references:
  - source: encyclopedia-general-topology
    locator: Eberlein compacta
forms:
  subject: the connected Eberlein comb
---
## Definition

Equip $[0, 1] \times [0, 1]$ with the topology induced by the embedding $e : [0, 1] \times [0, 1] \to [0, 1] \times c_0([0, 1])$ given by $e(t, s) = (t, s \cdot \mathbf{1}_{\{t\}})$, where $c_0([0, 1])$ carries the topology of pointwise convergence.

## Description

The connected Eberlein comb is a [compact](../../properties/compact.md), [Hausdorff](../../properties/t2.md), [connected](../../properties/connected.md), [first-countable](../../properties/first-countable.md), [hereditarily paracompact](../../properties/hereditarily-paracompact.md) [Eberlein compactum](../../properties/eberlein-compact.md) of [cardinality](../../properties/cardinality-at-most-c.md) and [weight at most continuum](../../properties/weight-at-most-c.md) that fails the [countable chain condition](../../properties/countable-chain-condition.md) because its continuum of vertical fibres $\{t\} \times (0, 1]$ are pairwise disjoint nonempty open sets.
