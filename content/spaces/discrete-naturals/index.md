---
name: Countably infinite discrete space (the natural numbers, discrete)
aliases: [countable discrete space, discrete topology on ℕ]
cross_ids:
  steen-seebach: [2]
  pi-base: S000002
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: ℕ
  module: TopologyByExample.Spaces.DiscreteNat
references:
  - {source: steen-seebach-2e, locator: "Example 2", note: "the discrete topology on a countably infinite set"}
forms:
  subject: the countably infinite discrete space
---
## Definition

The space is the set $\mathbb{N} = \{0, 1, 2, \dots\}$ with the discrete topology:
every subset is open.

## Description

The space is [discrete](discrete.md), so it is metrizable, since
[discrete spaces are metrizable](../../theorems/discrete-implies-metrizable.md),
and weakly locally compact, since
[discrete spaces are weakly locally compact](../../theorems/discrete-implies-weakly-locally-compact.md).
It is [countable](countable.md), so it is σ-compact and Lindelöf, since
[countable spaces are σ-compact](../../theorems/countable-implies-sigma-compact.md)
and [countable spaces are Lindelöf](../../theorems/countable-implies-lindelof.md).
It is [infinite](finite.md), so it is not compact, since
[compact discrete spaces are finite](../../theorems/discrete-compact-implies-finite.md),
and therefore not countably compact, since
[countably compact Lindelöf spaces are compact](../../theorems/lindelof-countably-compact-implies-compact.md).
