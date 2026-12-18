---
name: Indiscrete power set of the reals
aliases: []
family: indiscrete-spaces
hypothesis:
- nontrivial
hypothesis_phrase: $X$ has at least two points
order: 7
example: the power set $\mathcal{P}(\mathbb{R})$
example_name: indiscrete power set of the reals
witness:
  X: WithTopology (Set ℝ) ⊤
witness_proofs:
  nontrivial: TopologyByExample.SmallPropertySetWitnesses.indiscretePowerSetReals_nontrivial
construction: base
lean:
  module: TopologyByExample.Spaces.SmallPropertySetWitnesses
forms:
  subject: the indiscrete power set of the reals
---
## Definition

The **indiscrete power set of the reals** is $\mathcal{P}(\mathbb{R})$ equipped with the indiscrete topology, in which the only open sets are the empty set and the whole space.

## Description

It belongs to the [family of indiscrete spaces](../../families/indiscrete-spaces/index.md), has cardinality $2^{\mathfrak{c}}$ — so it has [cardinality at most $2^{\mathfrak{c}}$](cardinality-at-most-2-to-c.md), [not equal to $\mathfrak{c}$](cardinality-c.md), and [not less than $\mathfrak{c}$](cardinality-less-than-c.md) — and is [not biconnected](biconnected.md).
