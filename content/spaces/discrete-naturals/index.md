---
name: Countably infinite discrete space (the natural numbers, discrete)
aliases: [countable discrete space, discrete topology on ℕ]
cross_ids:
  steen-seebach: [2]
  pi-base: S000002
construction: base
lean:
  type: ℕ
  module: Mathlib.Topology.Instances.Nat
references:
  - {source: steen-seebach-2e, locator: "Example 2", note: "the discrete topology on a countably infinite set"}
---
## Definition

The space is the set $\mathbb{N} = \{0, 1, 2, \dots\}$ with the discrete
topology: every subset is open.

## Description

Being [discrete](discrete.md), the space is metrizable, since
[discrete spaces are metrizable](../../theorems/discrete-implies-metrizable.md),
and weakly locally compact, since
[discrete spaces are weakly locally compact](../../theorems/discrete-implies-weakly-locally-compact.md).
Being [countable](countable.md), it is σ-compact and Lindelöf. It is
[infinite](finite.md), so it is not compact, since
[compact discrete spaces are finite](../../theorems/discrete-compact-implies-finite.md),
and therefore not countably compact, since
[countably compact Lindelöf spaces are compact](../../theorems/lindelof-countably-compact-implies-compact.md).
