---
name: Countable power of the rationals
aliases: ['$\mathbb{Q}^{\mathbb{N}}$', '$\mathbb{Q}^\omega$', space of rational sequences]
cross_ids:
  pi-base: S000146
construction:
  operator: countable-power
  args: [rationals]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "ℕ → ℚ"
  module: TopologyByExample.Spaces.RealAndMetric.Bundle02
forms:
  subject: the countable power of the rationals
---
## Definition

The space $\mathbb{Q}^{\mathbb{N}}$ is the
[countable power](../../operators/countable-power.md) of the
[rationals](../rationals/index.md): the set of all sequences of rational numbers,
with the product topology. It is the subspace of the
[countable power of the real line](../real-power/index.md) consisting of the
sequences with every term rational.

## Description

The space is [separable](../../theorems/countable-power-separable.md),
[metrizable](../../theorems/countable-power-metrizable.md) and
[zero-dimensional](../../theorems/countable-power-zero-dimensional.md), like
$\mathbb{Q}$, but it is uncountable, since it is
[not σ-compact](../../theorems/countable-power-sigma-compact.md), $\mathbb{Q}$ not
being compact, and
[countable spaces are σ-compact](../../theorems/countable-implies-sigma-compact.md).
It shares the failures of $\mathbb{Q}$ too:
it is [not of second category](../../theorems/countable-power-second-category.md),
and so [not completely metrizable](../../theorems/countable-power-completely-metrizable.md),
and it is [not weakly locally compact](../../theorems/countable-power-weakly-locally-compact.md).

It is [homeomorphic to its own square](results/homeomorphic-to-square.md).
