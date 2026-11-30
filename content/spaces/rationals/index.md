---
name: Rational numbers
aliases: [the rationals, ℚ]
cross_ids:
  steen-seebach: [30]
  pi-base: S000027
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: ℚ
  module: Mathlib.Topology.Instances.Rat
references:
  - {source: steen-seebach-2e, locator: "Example 30"}
forms:
  subject: the rational numbers
---
## Definition

The space is the set $\mathbb{Q}$ of rational numbers with the subspace topology
of the Euclidean line, which is the topology of the metric
$d(p, q) = |p - q|$.

## Description

The rationals are [metrizable](metrizable.md) and [countable](countable.md). They
are therefore separable, Lindelöf and σ-compact, since
[countable spaces are separable](../../theorems/countable-implies-separable.md),
[countable spaces are Lindelöf](../../theorems/countable-implies-lindelof.md) and
[countable spaces are σ-compact](../../theorems/countable-implies-sigma-compact.md).
They are [not weakly locally compact](weakly-locally-compact.md), so they are not
compact, since
[compact spaces are weakly locally compact](../../theorems/compact-implies-weakly-locally-compact.md).
So a σ-compact metrizable space need not be weakly locally compact.
