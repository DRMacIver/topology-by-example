---
name: Closed ordinal space $[0, \mathfrak{c}^+]$
aliases: [Successor ordinal of the continuum]
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.ClosedOrdinalCPlus.nonempty
  - condition: nontrivial
    status: lean
    lean: TopologyByExample.ClosedOrdinalCPlus.nontrivial
lean:
  type: TopologyByExample.ClosedOrdinalCPlus.Space
  module: TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
forms:
  subject: the closed ordinal space $[0, \mathfrak{c}^+]$
---
## Definition

Fix a well-ordering of $\mathcal{P}(\mathbb{R})$ and let $C^+$ be the initial segment of elements having at most $\mathfrak{c}$ predecessors, which is order-isomorphic to the cardinal successor $\mathfrak{c}^+$. Adjoining a top element $\top$ produces the well-ordered set $[0, \mathfrak{c}^+] = C^+ \cup \{\top\}$. The **closed ordinal space $[0, \mathfrak{c}^+]$** is this set equipped with its order topology.

## Description

The closed ordinal space $[0, \mathfrak{c}^+]$ is [compact](compact.md), [linearly orderable](linearly-orderable.md), and [scattered](scattered.md). Because it contains more than $\mathfrak{c}$ isolated successor ordinals, it does [not have weight at most continuum](weight-at-most-c.md). Its open subspace $[0, \mathfrak{c}^+)$ fails to be paracompact, so $[0, \mathfrak{c}^+]$ is [not hereditarily paracompact](hereditarily-paracompact.md).
