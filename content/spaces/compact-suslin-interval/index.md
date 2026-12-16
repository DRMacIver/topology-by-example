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
  module: TopologyByExample.Spaces.OrderAndOrdinal.Bundle08
forms: {subject: the compact Suslin interval}
references:
- source: handbook-set-theoretic-topology
  locator: "Chapter 6, Proposition 3.8, p. 252; Lemma 6.2, p. 266; Theorem 6.6, p. 268"
  note: "construction of the underlying Suslin line"
---
## Definition

Assume [that a normal binary Souslin tree exists](../../axioms/binary-souslin-tree.md), and let $L$ be the resulting [nowhere-separable Suslin line](../suslin-line/index.md), whose linear order is dense and conditionally complete and in which every nonempty open interval is nonseparable. Choose two points $a < b$ in $L$. The **compact Suslin interval** is the closed interval $S = [a, b] \subseteq L$ equipped with the subspace topology. Because $[a, b]$ is order-convex in $L$, this subspace topology coincides with the order topology on $[a, b]$.

## Description

The space $S$ is [compact](compact.md), [Hausdorff](t2.md), [perfectly normal](perfectly-normal.md), [connected](connected.md) and [locally connected](locally-connected.md), yet [every path is constant](totally-path-disconnected.md) and $S$ is [not separable](separable.md). Thus compactness, perfect normality and local connectedness together do not imply separability or the existence of nonconstant paths.
