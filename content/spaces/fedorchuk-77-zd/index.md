---
name: Fedorchuk 1977 zero-dimensional compactum
construction: base
requires:
- splitting-number-aleph-one
- continuum-power-aleph-one
conditions:
- condition: nonempty
  status: lean
  lean: TopologyByExample.Fedorchuk77Zd.nonempty
  lean_proof: TopologyByExample.Fedorchuk77Zd.nonempty required_pos_splitting_2d_number_2d_aleph_2d_one
    required_pos_continuum_2d_power_2d_aleph_2d_one
- condition: nontrivial
  status: lean
  lean: TopologyByExample.Fedorchuk77Zd.nontrivial
  lean_proof: TopologyByExample.Fedorchuk77Zd.nontrivial required_pos_splitting_2d_number_2d_aleph_2d_one
    required_pos_continuum_2d_power_2d_aleph_2d_one
lean:
  type: TopologyByExample.Fedorchuk77Zd.Space required_pos_splitting_2d_number_2d_aleph_2d_one
    required_pos_continuum_2d_power_2d_aleph_2d_one
  module: TopologyByExample.Spaces.CompactHausdorffBatch8Fedorchuk77
references:
- source: handbook-set-theoretic-topology
  locator: Chapter 3 (van Douwen), p. 132
- source: pearl-2007-open-problems-ii
  locator: Efimov's problem, pp. 173–174
forms:
  subject: the Fedorchuk 1977 zero-dimensional compactum
---
## Definition

Assume [$\mathfrak{s} = \aleph_1$](../../axioms/splitting-number-aleph-one.md) and [$2^{\aleph_1} = \mathfrak{c}$](../../axioms/continuum-power-aleph-one.md). Form an $\omega_1$-length inverse limit of two-point resolutions starting from $2^\omega$, guided by a size-$\aleph_1$ splitting family, an independent family of size $\aleph_1$, and an Alexandroff doubling stage.

## Description

This space is [compact](../../properties/compact.md), [Hausdorff](../../properties/t2.md), [zero-dimensional](../../properties/zero-dimensional.md), of [cardinality at most continuum](../../properties/cardinality-at-most-c.md), and of [weight at most continuum](../../properties/weight-at-most-c.md), yet fails the [countable chain condition](../../properties/countable-chain-condition.md), is [not countably tight](../../properties/countable-tightness.md), admits [no nontrivial convergent sequence](../../properties/has-nontrivial-convergent-sequence.md), and [does not contain $\beta\mathbb{N}$](../../properties/contains-beta-nat.md).
