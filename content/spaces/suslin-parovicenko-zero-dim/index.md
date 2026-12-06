---
name: Zero-dimensional Parovičenko compactification of $\mathbb{N}$ with Suslin remainder
construction: base
requires: [binary-souslin-tree]
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.SuslinParovicenkoZeroDim.nonempty
  - condition: nontrivial
    status: lean
    lean: TopologyByExample.SuslinParovicenkoZeroDim.nontrivial
lean:
  type: TopologyByExample.SuslinParovicenkoZeroDim.Space required_pos_binary_2d_souslin_2d_tree
  module: TopologyByExample.Spaces.CompactHausdorffBatch6SLSpaces
references:
  - source: parovicenko-1963
    locator: Theorem 1
  - source: handbook-set-theoretic-topology
    locator: Chapter 7 (Roitman)
forms:
  subject: the zero-dimensional Parovičenko compactification of $\mathbb{N}$ with Suslin remainder
---
## Definition

Assume [the existence of a normal binary Souslin tree](../../axioms/binary-souslin-tree.md). Split the $\aleph_1$ principal tree nodes of a compact Suslin interval $S$ to obtain a zero-dimensional, hereditarily Lindelöf, non-separable compactum $K_T$ of weight $\aleph_1$, apply Parovičenko’s surjection theorem to obtain a continuous surjection $f : \mathbb{N}^* \twoheadrightarrow K_T$, and form the quotient compactification $X = \beta\mathbb{N} / {\sim_f} = \mathbb{N} \cup K_T$.

## Description

This compactification is [compact](../../properties/compact.md), [Hausdorff](../../properties/t2.md), [separable](../../properties/separable.md), [zero-dimensional](../../properties/zero-dimensional.md), [perfectly normal](../../properties/perfectly-normal.md), [hereditarily paracompact](../../properties/hereditarily-paracompact.md), and [first countable](../../properties/first-countable.md), yet it is [not hereditarily separable](../../properties/hereditarily-separable.md) because its closed remainder $K_T$ is non-separable.
