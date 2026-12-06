---
name: Parovičenko compactification of $\mathbb{N}$ with Suslin interval remainder
construction: base
requires: [binary-souslin-tree]
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.SuslinParovicenkoInterval.nonempty
  - condition: nontrivial
    status: lean
    lean: TopologyByExample.SuslinParovicenkoInterval.nontrivial
lean:
  type: TopologyByExample.SuslinParovicenkoInterval.Space required_pos_binary_2d_souslin_2d_tree
  module: TopologyByExample.Spaces.CompactHausdorffBatch6SLSpaces
references:
  - source: parovicenko-1963
    locator: Theorem 1
  - source: handbook-set-theoretic-topology
    locator: Chapter 7 (Roitman)
forms:
  subject: the Parovičenko compactification of $\mathbb{N}$ with Suslin interval remainder
---
## Definition

Assume [the existence of a normal binary Souslin tree](../../axioms/binary-souslin-tree.md). Compose Parovičenko’s surjection $\mathbb{N}^* \twoheadrightarrow K_T$ with the monotone surjection $K_T \twoheadrightarrow S$ onto a compact Suslin interval $S$ to obtain a continuous surjection $f : \mathbb{N}^* \twoheadrightarrow S$, and form the quotient compactification $X = \beta\mathbb{N} / {\sim_f} = \mathbb{N} \cup S$.

## Description

This compactification is [compact](../../properties/compact.md), [Hausdorff](../../properties/t2.md), [separable](../../properties/separable.md), [perfectly normal](../../properties/perfectly-normal.md), [hereditarily paracompact](../../properties/hereditarily-paracompact.md), and [first countable](../../properties/first-countable.md), yet it is [not hereditarily separable](../../properties/hereditarily-separable.md), [not zero-dimensional](../../properties/zero-dimensional.md) (containing the connected Suslin interval $S$), and [disconnected](../../properties/connected.md).
