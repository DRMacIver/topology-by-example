---
name: Discrete power set of the reals
aliases: []
family: discrete-spaces
hypothesis:
- uncountable
hypothesis_phrase: $X$ is uncountable
order: 3
witness:
  X: TopologyByExample.DiscreteSourceCardinalities.PowerSetReals
witness_proofs:
  uncountable: TopologyByExample.DiscreteSourceCardinalities.powerSetReals_uncountable
example: the power set $\mathcal P(\mathbb{R})$
example_name: discrete power set of the reals
cross_ids:
  steen-seebach:
  - 3
  pi-base: S000219
construction: base
lean:
  module: TopologyByExample.Spaces.DiscreteSourceCardinalities
forms:
  subject: the discrete power set of the reals
---
## Definition

The **discrete power set of the reals** has underlying set $\mathcal P(\mathbb{R})$, with every subset open.
