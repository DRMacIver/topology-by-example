---
name: Uncountable discrete space
aliases: [discrete topology on ℝ, uncountable discrete topology, the real line with the discrete topology]
family: discrete-spaces
hypothesis: [uncountable]
witness: {X: WithDiscreteTopology ℝ}
example: "the real line $\\mathbb{R}$"
witness_proofs:
  uncountable: "⟨TopologyByExample.DiscreteReals.not_countable⟩"
cross_ids:
  steen-seebach: [3]
  pi-base: S000003
construction: base
lean:
  module: TopologyByExample.Spaces.DiscreteReals
references:
  - {source: steen-seebach-2e, locator: "Example 3", note: "the discrete topology on an arbitrary uncountable set"}
forms:
  subject: the uncountable discrete space
---
## Definition

The space is the set $\mathbb{R}$ of real numbers with the discrete topology: every
subset is open. Every uncountable discrete space has the properties listed here;
the real line is the standard example.

## Description

Being [discrete](../../families/discrete-spaces/values/discrete.md), the space is
metrizable, since
[discrete spaces are metrizable](../../theorems/discrete-implies-metrizable.md).
Being discrete and uncountable, it is
[not Lindelöf](../../families/discrete-spaces/values/uncountable.md), and
therefore, since
[second countable spaces are Lindelöf](../../theorems/second-countable-implies-lindelof.md),
not second countable. So a metrizable space need not be second countable.
