---
name: Cofinite power set of the reals
aliases: []
family: cofinite-topology
hypothesis: [continuum]
hypothesis_phrase: $X$ has at least the cardinality of the continuum
order: 3
witness:
  X: Set ℝ
witness_proofs:
  continuum: TopologyByExample.HasCofiniteTopology.continuum_le_power
example: the power set of the reals $\mathcal P(\mathbb R)$
example_name: the cofinite power set of the reals
construction: base
lean:
  module: TopologyByExample.Theorems.SetTheoretic.Bundle08
forms:
  subject: the cofinite power set of the reals
---
## Definition

Equip $\mathcal P(\mathbb R)$ with the [cofinite topology](../../families/cofinite-topology/index.md).
The open sets are the empty set and all sets with finite complement.

## Description

The cofinite power set of the reals has [cardinality $2^{\mathfrak c}$](cardinality-2-to-c.md).
