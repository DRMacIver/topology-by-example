---
name: Indiscrete double power set of the reals
aliases: []
family: indiscrete-spaces
hypothesis:
- nontrivial
hypothesis_phrase: $X$ has at least two points
order: 5
witness:
  X: WithTopology TopologyByExample.SizeTwoGapResolutions.SuperContinuum ⊤
witness_proofs:
  nontrivial: TopologyByExample.SizeTwoGapResolutions.indiscreteSuperContinuum_nontrivial
example: the double power set $\mathcal{P}(\mathcal{P}(\mathbb{R}))$
example_name: indiscrete double power set of the reals
construction: base
lean:
  module: TopologyByExample.Theorems.SizeTwoGapResolutions
forms:
  subject: the indiscrete double power set of the reals
---
## Definition

The **indiscrete double power set of the reals** is $\mathcal{P}(\mathcal{P}(\mathbb{R}))$ equipped with the indiscrete topology, in which the only open sets are the empty set and the whole space.

## Description

It belongs to the [family of indiscrete spaces](../../families/indiscrete-spaces/index.md) and has cardinality $2^{2^{\mathfrak{c}}} > 2^{\mathfrak{c}}$, so it does not have [cardinality at most $2^{\mathfrak{c}}$](cardinality-at-most-2-to-c.md).
