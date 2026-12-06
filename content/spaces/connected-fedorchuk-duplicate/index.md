---
name: Alexandroff duplicate of the connected Fedorchuk compactum
construction: base
requires: [diamond]
conditions:
  - condition: nonempty
    status: lean
    lean: instance
  - condition: nontrivial
    status: lean
    lean: instance
lean:
  type: TopologyByExample.ConnectedFedorchukDuplicate.Space required_pos_diamond
  module: TopologyByExample.Spaces.CompactHausdorffBatch6Efimov
references:
  - source: handbook-set-theoretic-topology
    locator: Chapter 7 (Roitman) and Chapter 19
  - source: encyclopedia-general-topology
    locator: p. 166
forms:
  subject: the Alexandroff duplicate of the connected Fedorchuk compactum
---
## Definition

Assume [the diamond principle](../../axioms/diamond.md). Form the Alexandroff duplicate of the connected Fedorchuk compactum.

## Description

This space is a non-zero-dimensional, disconnected, completely normal, countably tight, non-ccc, non-separable Efimov compactum of weight exceeding continuum under $\diamondsuit$.
