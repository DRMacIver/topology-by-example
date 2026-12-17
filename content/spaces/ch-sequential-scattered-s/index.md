---
name: Sequential non-Fréchet scattered compact S-space under CH
construction: base
requires:
- ch
conditions:
- condition: nonempty
  status: lean
  lean: TopologyByExample.ChSequentialScatteredS.nonempty
  lean_proof: TopologyByExample.ChSequentialScatteredS.nonempty required_pos_ch
- condition: nontrivial
  status: lean
  lean: TopologyByExample.ChSequentialScatteredS.nontrivial
  lean_proof: TopologyByExample.ChSequentialScatteredS.nontrivial required_pos_ch
lean:
  type: TopologyByExample.ChSequentialScatteredS.Space required_pos_ch
  module: TopologyByExample.Spaces.CompactHausdorffBatch8ChSequentialS
references:
- source: todorcevic-1989-partition
  locator: Section 7
forms:
  subject: the sequential non-Fréchet scattered compact S-space under CH
---
## Definition

Assume [the continuum hypothesis](../../axioms/ch.md), which yields $\mathfrak{b} = \aleph_1$ and an enumeration of all infinite subsets of $\mathbb{N}$ of length $\omega_1$. By transfinite recursion on $\omega_1$, extend the locally compact scattered topology of [Todorčević’s strong S-space](../todorcevic-strong-s-space/index.md) to $\mathbb{N} \sqcup \omega_1$ with $\mathbb{N}$ open discrete so that no infinite subset of $\mathbb{N}$ remains closed discrete while $\mathbb{N}$ fails to be relatively compact in any initial stage. The space is the one-point compactification of this locally compact extension.

## Description

This space is [compact](../../properties/compact.md), [Hausdorff](../../properties/t2.md), [zero-dimensional](../../properties/zero-dimensional.md), [scattered](../../properties/scattered.md), [hereditarily separable](../../properties/hereditarily-separable.md), [sequential](../../properties/sequential.md), of [cardinality at most continuum](../../properties/cardinality-at-most-c.md), and of [weight at most continuum](../../properties/weight-at-most-c.md), yet is [not Fréchet–Urysohn](../../properties/frechet-urysohn.md), [not radial](../../properties/radial.md), and [not completely normal](../../properties/completely-normal.md).
