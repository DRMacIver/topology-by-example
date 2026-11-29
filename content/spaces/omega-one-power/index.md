---
name: Countable power of the first uncountable ordinal
aliases: [ω₁^ℕ, ω₁^ω]
construction:
  operator: countable-power
  args: [omega-one]
lean:
  type: "ℕ → TopologyByExample.OmegaOne"
  module: TopologyByExample.Spaces.OmegaOnePower
---
## Definition

The space is the [countable power](../../operators/countable-power.md)
$\omega_1^{\mathbb{N}}$ of the [first uncountable ordinal](../omega-one/index.md):
the set of sequences of countable ordinals with the product topology.

## Description

The space is first countable and Hausdorff, because $\omega_1$ is and
[a countable power of a first countable space is first countable](../../theorems/countable-power-first-countable.md)
and [a countable power of a Hausdorff space is Hausdorff](../../theorems/countable-power-t2.md).
It is ω-bounded, since
[a countable power of an ω-bounded space is ω-bounded](../../theorems/countable-power-omega-bounded.md),
and so countably compact and, being first countable, sequentially compact. It
is not compact, since
[a countable power is compact exactly when the space is](../../theorems/countable-power-compact.md),
and not weakly locally compact, since
[a countable power is weakly locally compact exactly when the space is compact](../../theorems/countable-power-weakly-locally-compact.md).
So it differs from $\omega_1$ only in weak local compactness: a sequentially
compact, first countable Hausdorff space that is neither compact nor weakly
locally compact.
