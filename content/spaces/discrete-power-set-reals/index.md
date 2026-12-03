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

The **discrete power set of the reals** is the power set $\mathcal{P}(\mathbb{R})$ equipped
with the discrete topology, in which every subset is open.

## Description

The space is [discrete](../../families/discrete-spaces/values/discrete.md), hence
[metrizable](../../theorems/discrete-implies-metrizable.md), and
[uncountable](../../families/discrete-spaces/values/uncountable.md) (in particular not
Lindelöf). Its cardinality is $2^{\mathfrak{c}}$, so it has
[cardinality at most $2^{\mathfrak{c}}$](cardinality-at-most-2-to-c.md),
[not $\mathfrak{c}$](cardinality-c.md), and
[not strictly less than $\mathfrak{c}$](cardinality-less-than-c.md).
