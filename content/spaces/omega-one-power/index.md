---
name: Countable power of the first uncountable ordinal
aliases: ['$\omega_1^{\mathbb{N}}$', '$\omega_1^\omega$']
construction:
  operator: countable-power
  args: [omega-one]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: "ℕ → TopologyByExample.OmegaOne"
  module: TopologyByExample.Spaces.OrderAndOrdinal.Bundle05
forms:
  subject: the countable power of the first uncountable ordinal
---
## Definition

The space is the [countable power](../../operators/countable-power.md)
$\omega_1^{\mathbb{N}}$ of the [first uncountable ordinal](../omega-one/index.md):
the set of sequences of countable ordinals with the product topology.

## Description

The space $\omega_1$ is [first countable](../omega-one/first-countable.md), and it
is Hausdorff, since it is [linearly orderable](../omega-one/linearly-orderable.md)
and [linearly orderable spaces are Hausdorff](../../theorems/linearly-orderable-implies-t2.md).
So $\omega_1^{\mathbb{N}}$ is first countable and Hausdorff, since
[a countable power of a first countable space is first countable](../../theorems/countable-power-first-countable.md)
and [a countable power of a Hausdorff space is Hausdorff](../../theorems/countable-power-t2.md).
It is ω-bounded, since $\omega_1$ is [ω-bounded](../omega-one/omega-bounded.md) and
[a countable power of an ω-bounded space is ω-bounded](../../theorems/countable-power-omega-bounded.md).
It is therefore countably compact, since
[ω-bounded spaces are countably compact](../../theorems/omega-bounded-implies-countably-compact.md),
and, being first countable, sequentially compact, since
[first countable spaces are Fréchet–Urysohn](../../theorems/first-countable-implies-frechet-urysohn.md),
[Fréchet–Urysohn spaces are sequential](../../theorems/frechet-urysohn-implies-sequential.md)
and
[sequential countably compact spaces are sequentially compact](../../theorems/sequential-countably-compact-implies-sequentially-compact.md).

The space is not compact, since $\omega_1$ is [not compact](../omega-one/compact.md) and
[a countable power is compact exactly when the space is](../../theorems/countable-power-compact.md).
It is not weakly locally compact, since
[a countable power is weakly locally compact exactly when the space is compact](../../theorems/countable-power-weakly-locally-compact.md).
So, of the properties named here, it differs from $\omega_1$ only in weak local
compactness: it is a sequentially compact, first countable Hausdorff space that
is neither compact nor weakly locally compact.

It is [normal](normal.md) but [not completely normal](completely-normal.md), while
$\omega_1$ itself is completely normal.
