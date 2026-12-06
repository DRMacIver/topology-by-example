---
name: First-countable compact S-space under CH
construction: base
requires: [ch]
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.CHCompactSSpace.nonempty
  - condition: nontrivial
    status: lean
    lean: TopologyByExample.CHCompactSSpace.nontrivial
lean:
  type: TopologyByExample.CHCompactSSpace.Space required_pos_ch
  module: TopologyByExample.Spaces.CompactHausdorffBatch6SLSpaces
references:
  - source: handbook-set-theoretic-topology
    locator: Chapter 7 (Roitman), §3
  - source: encyclopedia-general-topology
    locator: L-spaces and S-spaces
forms:
  subject: the first-countable compact S-space under CH
---
## Definition

Assume [the continuum hypothesis](../../axioms/ch.md). Refine the Cantor space $\{0, 1\}^{\mathbb{N}}$ along an $\omega_1$-enumeration to a locally compact, first-countable, zero-dimensional, hereditarily separable scattered space $B$ admitting a continuous bijection $\pi : B \to \{0, 1\}^{\mathbb{N}}$, and compactify $B$ by adjoining a remainder copy of $\{0, 1\}^{\mathbb{N}}$ whose basic clopen neighbourhoods of $c \in \{0, 1\}^{\mathbb{N}}$ are the $k$-th cylinder around $c$ together with its $\pi$-preimage minus a compact open neighbourhood of $\pi^{-1}(c)$.

## Description

This space is [compact](../../properties/compact.md), [Hausdorff](../../properties/t2.md), [zero-dimensional](../../properties/zero-dimensional.md), [first countable](../../properties/first-countable.md), and [hereditarily separable](../../properties/hereditarily-separable.md), yet it is [not completely normal](../../properties/completely-normal.md) (and hence neither [perfectly normal](../../properties/perfectly-normal.md) nor [hereditarily paracompact](../../properties/hereditarily-paracompact.md)).
