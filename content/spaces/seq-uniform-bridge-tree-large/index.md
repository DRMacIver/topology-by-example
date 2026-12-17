---
name: 'Large sequentially discrete uniform bridge tree'
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.SeqUniformBridgeTree.BigMeagre
  module: TopologyByExample.Spaces.SeqUniformBridgeTree
forms:
  subject: 'the large sequentially discrete uniform bridge tree'
---
## Definition

Let $T$ be [the sequentially discrete uniform bridge tree](../seq-uniform-bridge-tree/index.md) with its closed discrete set $P$ of global apexes, and let $D$ be the discrete space of cardinality $2^{2^{\mathfrak{c}}}$. Form the quotient space $X$ of $T \times D$ obtained by collapsing each fibre $\{p\} \times D$ ($p \in P$) to a single point.

## Description

The space is [Hausdorff](t2.md), [paracompact](paracompact.md), [not Lindelöf](lindelof.md), [biconnected](biconnected.md), has [no countable dispersion set](has-countable-dispersion-set.md), is [sequentially discrete](sequentially-discrete.md), [not of second category](second-category.md), [contains $\beta\mathbb{N}$](contains-beta-nat.md), and has [cardinality strictly greater than $2^{\mathfrak{c}}$](cardinality-at-most-2-to-c.md).
