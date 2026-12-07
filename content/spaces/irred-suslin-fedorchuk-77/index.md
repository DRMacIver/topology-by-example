---
name: Irreducible Suslin–Fedorchuk 1977 zero-dimensional compactum
construction: base
requires:
- binary-souslin-tree
- splitting-number-aleph-one
- continuum-power-aleph-one
conditions:
- condition: nonempty
  status: lean
  lean: TopologyByExample.IrredSuslinFedorchuk77.nonempty
  lean_proof: TopologyByExample.IrredSuslinFedorchuk77.nonempty required_pos_binary_2d_souslin_2d_tree required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
- condition: nontrivial
  status: lean
  lean: TopologyByExample.IrredSuslinFedorchuk77.nontrivial
  lean_proof: TopologyByExample.IrredSuslinFedorchuk77.nontrivial required_pos_binary_2d_souslin_2d_tree required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
lean:
  type: TopologyByExample.IrredSuslinFedorchuk77.Space required_pos_binary_2d_souslin_2d_tree required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
  module: TopologyByExample.Spaces.CompactHausdorffBatch12SuslinFedorchuk77
references:
- source: handbook-set-theoretic-topology
  locator: Chapter 3 (van Douwen), p. 132
- source: pearl-2007-open-problems-ii
  locator: Efimov's problem, pp. 173–174
forms:
  subject: the irreducible Suslin–Fedorchuk 1977 zero-dimensional compactum
---
## Definition

Assume [the existence of a normal binary Souslin tree](../../axioms/binary-souslin-tree.md), [$\mathfrak{s} = \aleph_1$](../../axioms/splitting-number-aleph-one.md), and [$2^{\aleph_1} = \mathfrak{c}$](../../axioms/continuum-power-aleph-one.md). Starting from the zero-dimensional partial Suslin double arrow $S_0$, form an $\omega_1$-stage zero-dimensional pullback-resolution inverse limit $X$ destroying all nontrivial convergent sequences via a splitting family of cardinality $\aleph_1$, pass to a minimal closed subspace $K \subseteq X$ surjecting onto $S_0$, and take the product $K \times F_{\mathrm{sep}}$ with the [separable Fedorchuk 1977 zero-dimensional compactum](../fedorchuk-77-sep-zd/index.md).

## Description

This space is [compact](../../properties/compact.md), [Hausdorff](../../properties/t2.md), [zero-dimensional](../../properties/zero-dimensional.md), satisfies the [countable chain condition](../../properties/countable-chain-condition.md), and has [cardinality at most continuum](../../properties/cardinality-at-most-c.md) and [weight at most continuum](../../properties/weight-at-most-c.md), yet is [not separable](../../properties/separable.md), [not countably tight](../../properties/countable-tightness.md), [not completely normal](../../properties/completely-normal.md), admits [no nontrivial convergent sequence](../../properties/has-nontrivial-convergent-sequence.md), and [does not contain $\beta\mathbb{N}$](../../properties/contains-beta-nat.md).
