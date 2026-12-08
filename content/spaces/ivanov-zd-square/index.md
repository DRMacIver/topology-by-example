---
name: Square of Ivanov’s zero-dimensional compactum under diamond
construction: base
requires:
- diamond
conditions:
- condition: nonempty
  status: lean
  lean: TopologyByExample.IvanovZdSquare.nonempty
- condition: nontrivial
  status: lean
  lean: TopologyByExample.IvanovZdSquare.nontrivial
lean:
  type: TopologyByExample.IvanovZdSquare.Space required_pos_diamond
  module: TopologyByExample.Spaces.CompactHausdorffBatch9Ivanov
references:
- source: handbook-set-theoretic-topology
  locator: Chapter 7 (Roitman), §2
forms:
  subject: the square of Ivanov’s zero-dimensional compactum under diamond
---
## Definition

Assume [the diamond principle](../../axioms/diamond.md). Construct a zero-dimensional Fedorchuk-type inverse limit $X \subseteq (2^\omega)^{\omega_1}$ in which the diamond sequence guesses countable subsets of both $X$ and $X^2$ and each stage splitting assigns pairs of dense values to disjoint neighbourhoods of off-diagonal approaching pairs, so that $X^2$ remains hereditarily separable. The space is the square $X \times X$.

## Description

This space is [compact](../../properties/compact.md), [Hausdorff](../../properties/t2.md), [zero-dimensional](../../properties/zero-dimensional.md), [hereditarily separable](../../properties/hereditarily-separable.md), [countably tight](../../properties/countable-tightness.md), and of [weight at most continuum](../../properties/weight-at-most-c.md), yet has [cardinality greater than continuum](../../properties/cardinality-at-most-c.md), is [not completely normal](../../properties/completely-normal.md), admits [no nontrivial convergent sequence](../../properties/has-nontrivial-convergent-sequence.md), and [does not contain $\beta\mathbb{N}$](../../properties/contains-beta-nat.md).
