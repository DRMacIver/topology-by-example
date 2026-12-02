---
name: The Cantor cone with Suslin height
aliases: []
construction: base
requires: [binary-souslin-tree]
conditions:
- {condition: nonempty, status: lean, lean: instance}
- {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.SuslinCantorCone.ConditionalSpace required_pos_binary_2d_souslin_2d_tree
  module: TopologyByExample.Spaces.SuslinCantorCone
forms: {subject: the Cantor cone with Suslin height}
references:
- source: handbook-set-theoretic-topology
  locator: "Chapter 6, Proposition 3.8, p. 252; Lemma 6.2, p. 266; Theorem 6.6, p. 268"
  note: "source components for the Suslin interval; the cone is an additional construction"
---
## Definition

Assume [that a normal binary Souslin tree exists](../../axioms/binary-souslin-tree.md).
Let $S=[a,b]$, with $a<b$, be a closed interval in the
[selected nowhere-separable Suslin line](../suslin-line/index.md).
Let $C=\{0,1\}^{\mathbb N}$
with its product topology. On $C\times S$, identify all points of
$C\times\{a\}$ and make no other identifications. Give the resulting set
the quotient topology.

## Description

The cone is [compact](compact.md), [Hausdorff](results/t2.md) and
[perfectly normal](perfectly-normal.md). It is [connected](connected.md),
but [every path is constant](totally-path-disconnected.md).
Its open cylinder prevents [local connectedness](locally-connected.md),
and its height projection prevents [separability](separable.md).
