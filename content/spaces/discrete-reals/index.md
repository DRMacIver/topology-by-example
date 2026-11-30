---
name: Uncountable discrete space (the real line, discrete)
aliases: [discrete topology on ℝ, uncountable discrete topology]
cross_ids:
  steen-seebach: [3]
  pi-base: S000003
construction: base
lean:
  type: WithDiscreteTopology ℝ
  module: TopologyByExample.Spaces.DiscreteReals
references:
  - {source: steen-seebach-2e, locator: "Example 3", note: "the discrete topology on an arbitrary uncountable set"}
forms:
  subject: the uncountable discrete space
---
## Definition

The space is the set $\mathbb{R}$ of real numbers with the discrete topology:
every subset is open.

## Description

Being discrete, it is metrizable, since
[discrete spaces are metrizable](../../theorems/discrete-implies-metrizable.md).
Being discrete and uncountable, it is [not Lindelöf](countable.md), and therefore, since
[second countable spaces are Lindelöf](../../theorems/second-countable-implies-lindelof.md),
not second countable. So a metrizable space need not be second countable.
