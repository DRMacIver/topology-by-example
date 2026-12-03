---
name: A compact Suslin interval
aliases: []
construction: base
requires: [binary-souslin-tree]
conditions:
- {condition: nonempty, status: lean, lean: instance}
- {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.SuslinProductCone.Interval required_pos_binary_2d_souslin_2d_tree
  module: TopologyByExample.Spaces.CompactSuslinInterval
forms: {subject: the compact Suslin interval}
references:
- source: handbook-set-theoretic-topology
  locator: "Chapter 6, Proposition 3.8, p. 252; Lemma 6.2, p. 266; Theorem 6.6, p. 268"
  note: "construction of the underlying Suslin line"
---
## Definition

Assume [that a normal binary Souslin tree exists](../../axioms/binary-souslin-tree.md).
Choose $a<b$ in the [selected nowhere-separable Suslin line](../suslin-line/index.md).
The **compact Suslin interval** is $S=[a,b]$ with its subspace topology.

## Description

The interval is [compact](compact.md), [Hausdorff](t2.md),
[perfectly normal](perfectly-normal.md), [connected](connected.md) and
[locally connected](locally-connected.md). Nevertheless,
[every path is constant](totally-path-disconnected.md).
It is [nonseparable](separable.md).
