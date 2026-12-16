---
name: Fort space on an uncountable set
aliases: [uncountable Fort space, 'one-point compactification of an uncountable discrete space']
family: fort-spaces
hypothesis: [uncountable]
hypothesis_phrase: "$X$ is uncountable"
order: 2
witness: {X: "WithDiscreteTopology ℝ"}
example: "the real line $\\mathbb{R}$"
witness_proofs:
  uncountable: "⟨TopologyByExample.DiscreteReals.not_countable⟩"
cross_ids:
  steen-seebach: [24]
  pi-base: S000154
construction: base
lean:
  module: TopologyByExample.Theorems.SetTheoretic.Bundle07
forms:
  subject: the uncountable Fort space
---
## Definition

The Fort space on $X \cup \{\infty\}$ for an uncountable set $X$: every subset of $X$ is open, and
a set containing $\infty$ is open when its complement is finite. The example is $X = \mathbb{R}$.

## Description

The space is [compact](../../families/fort-spaces/values/compact.md) and
[Hausdorff](../../families/fort-spaces/values/t2.md) but
[not first countable](../../families/fort-spaces/values/not-first-countable.md). It is
[almost discrete](../../families/fort-spaces/values/almost-discrete.md) and uncountable, so it does not
satisfy the countable chain condition, since
[an almost discrete space satisfying the countable chain condition is countable](../../theorems/almost-discrete-countable-chain-condition-implies-countable.md).
It is nevertheless [sequentially compact](../../families/fort-spaces/values/sequentially-compact.md).
