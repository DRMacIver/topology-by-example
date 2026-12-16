---
name: Uncountable discrete space
aliases: [discrete topology on ℝ, uncountable discrete topology, the real line with the discrete topology]
family: discrete-spaces
hypothesis: [uncountable]
hypothesis_phrase: "$X$ is uncountable"
order: 2
witness: {X: WithDiscreteTopology ℝ}
example: "the real line $\\mathbb{R}$"
example_name: 'the discrete space $\mathbb{R}$'
witness_proofs:
  uncountable: "⟨TopologyByExample.DiscreteReals.not_countable⟩"
cross_ids:
  steen-seebach: [3]
  pi-base: [S000003]
construction: base
conditions:
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  module: TopologyByExample.Spaces.RealAndMetric.Bundle04
references:
  - {source: steen-seebach-2e, locator: "Example 3", note: "the discrete topology on an arbitrary uncountable set"}
forms:
  subject: the uncountable discrete space
---
## Definition

An uncountable set $X$ with the discrete topology, in which every subset is open;
for instance the real line $\mathbb{R}$ with the discrete topology.

## Description

The space is [metrizable](../../theorems/discrete-implies-metrizable.md) but, being
discrete and uncountable, [not Lindelöf](../../families/discrete-spaces/values/uncountable.md).
So it is not second countable, since
[second countable spaces are Lindelöf](../../theorems/second-countable-implies-lindelof.md),
and not separable, since
[separable metrizable spaces are second countable](../../theorems/separable-metrizable-implies-second-countable.md).
So a metrizable space need not be second countable or separable.
