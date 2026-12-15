---
name: Punctured countable power of the real line
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.AntipodalSequences.punctured_nonempty}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.AntipodalSequences.punctured_nontrivial}
lean:
  type: TopologyByExample.AntipodalSequences.Punctured
  module: TopologyByExample.Spaces.AntipodalSequences
forms:
  subject: the punctured countable power of the real line
---
## Definition

Let $E=\mathbb R^{\mathbb N}\setminus\{0\}$ be the space of all real
sequences other than the zero sequence. Give $E$ the subspace topology
from the [countable power of the real line](../real-power/index.md),
with coordinates numbered from zero.

## Description

The right shift makes room for a [contraction](contractible.md) to the
first basis vector. The map identifying each sequence with its negative
gives a [double covering](../antipodal-sequences/results/double-covering.md)
of the [antipodal quotient](../antipodal-sequences/index.md).
