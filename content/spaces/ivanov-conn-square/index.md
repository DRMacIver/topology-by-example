---
name: Square of Ivanov’s connected compactum under diamond
construction: base
requires:
- diamond
conditions:
- condition: nonempty
  status: lean
  lean: TopologyByExample.IvanovConnSquare.nonempty
- condition: nontrivial
  status: lean
  lean: TopologyByExample.IvanovConnSquare.nontrivial
lean:
  type: TopologyByExample.IvanovConnSquare.Space required_pos_diamond
  module: TopologyByExample.Spaces.CompactHausdorffBatch9Ivanov
references:
- source: handbook-set-theoretic-topology
  locator: Chapter 7 (Roitman), §2
forms:
  subject: the square of Ivanov’s connected compactum under diamond
---
## Definition

Assume [the diamond principle](../../axioms/diamond.md). Construct a connected Fedorchuk-type inverse limit $X \subseteq [0, 1]^{\omega_1}$ with $[0, 1]$-fibre splittings defined by disjoint metric bump functions guided by a two-dimensional diamond sequence, so that $X^2$ is hereditarily separable. The space is the square $X \times X$.

## Description

This space is [compact](../../properties/compact.md), [Hausdorff](../../properties/t2.md), [connected](../../properties/connected.md), [hereditarily separable](../../properties/hereditarily-separable.md), [countably tight](../../properties/countable-tightness.md), and of [weight at most continuum](../../properties/weight-at-most-c.md), yet has [cardinality greater than continuum](../../properties/cardinality-at-most-c.md), is [not completely normal](../../properties/completely-normal.md), admits [no nontrivial convergent sequence](../../properties/has-nontrivial-convergent-sequence.md), and [does not contain $\beta\mathbb{N}$](../../properties/contains-beta-nat.md).
