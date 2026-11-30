---
name: Countably infinite discrete space
aliases: [countable discrete space, discrete topology on ℕ, the natural numbers with the discrete topology]
family: discrete-spaces
hypothesis: [countable, infinite]
witness: {X: ℕ}
example: "the natural numbers $\\mathbb{N}$"
cross_ids:
  steen-seebach: [2]
  pi-base: S000002
construction: base
lean:
  module: TopologyByExample.Spaces.DiscreteNat
references:
  - {source: steen-seebach-2e, locator: "Example 2", note: "the discrete topology on a countably infinite set"}
forms:
  subject: the countably infinite discrete space
---
## Definition

The space is the set $\mathbb{N} = \{0, 1, 2, \dots\}$ with the discrete topology:
every subset is open. Every countably infinite discrete space is homeomorphic to it.

## Description

The space is [discrete](../../families/discrete-spaces/values/discrete.md), so it
is metrizable, since
[discrete spaces are metrizable](../../theorems/discrete-implies-metrizable.md),
and weakly locally compact, since
[discrete spaces are weakly locally compact](../../theorems/discrete-implies-weakly-locally-compact.md).
It is [countable](../../families/discrete-spaces/values/countable.md), so it is
σ-compact and Lindelöf, since
[countable spaces are σ-compact](../../theorems/countable-implies-sigma-compact.md)
and [countable spaces are Lindelöf](../../theorems/countable-implies-lindelof.md).
It is [infinite](../../families/discrete-spaces/values/infinite.md), so it is not
compact, since
[compact discrete spaces are finite](../../theorems/discrete-compact-implies-finite.md),
and therefore not countably compact, since
[countably compact Lindelöf spaces are compact](../../theorems/lindelof-countably-compact-implies-compact.md).
So a σ-compact, Lindelöf, metrizable space need not be compact.
