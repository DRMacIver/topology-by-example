---
name: Luzin set with groupable ω-subcovers
construction: base
requires: [ch]
conditions:
  - {condition: nonempty, status: lean, lean: instance, lean_proof: TopologyByExample.GroupableLuzinSpace.nonempty required_pos_ch}
  - {condition: nontrivial, status: lean, lean: instance, lean_proof: TopologyByExample.GroupableLuzinSpace.nontrivial required_pos_ch}
lean:
  type: TopologyByExample.GroupableLuzinSpace
  module: TopologyByExample.Spaces.GroupableLuzin.Example
forms:
  subject: the Luzin set with groupable ω-subcovers
---
## Definition

Assume the [continuum hypothesis](../../axioms/ch.md).
Let $G=\mathbb Z^{\mathbb N}$ with the product of the discrete topologies
and let $L\subseteq G$ be the [special Luzin set](../special-luzin-set/index.md).
A *Luzin set* is an uncountable subset of $G$ meeting each meagre set
in a countable set.

Use the [enlargement theorem](../../theorems/luzin-extension-borel-covers.md)
to choose a Luzin set $Y\supseteq L$ with the following property.
If a sequence of Borel subsets of $G$ contains each finite subset of $Y$
in one member, it also contains each finite subset of some comeager
Borel superset of $Y$ in one member.
Give $Y$ the subspace topology.

## Description

This [zero-dimensional](zero-dimensional.md) [metrizable](metrizable.md)
[Baire space](baire.md) is [Rothberger](rothberger.md) and has
[groupable ω-subcovers](omega-choose-groupable.md).
It [fails the ω-Menger property](omega-menger.md), and its
[square fails the Menger property](results/square.md).
Every [ω-Rothberger space is ω-Menger](../../theorems/omega-rothberger-implies-omega-menger.md).
Thus the ω-Menger hypothesis in the [selection theorem for
tuples](../../theorems/zero-dimensional-rothberger-omega-menger-groupable-implies-omega-rothberger.md)
cannot be dropped under the continuum hypothesis.
