---
name: Cofinite double power set of the reals
aliases: []
family: cofinite-topology
hypothesis: [continuum]
hypothesis_phrase: $X$ has at least the cardinality of the continuum
order: 4
witness:
  X: Set (Set ℝ)
witness_proofs:
  continuum: TopologyByExample.HasCofiniteTopology.continuum_le_doublePower
example: the double power set of the reals $\mathcal P(\mathcal P(\mathbb R))$
example_name: the cofinite double power set of the reals
construction: base
lean:
  module: TopologyByExample.Theorems.SetTheoretic.Bundle08
forms:
  subject: the cofinite double power set of the reals
---
## Definition

Equip $\mathcal P(\mathcal P(\mathbb R))$ with the [cofinite topology](../../families/cofinite-topology/index.md).
The open sets are the empty set and all sets with finite complement.

## Description

The cofinite double power set of the reals has [cardinality greater than $2^{\mathfrak c}$](cardinality-at-most-2-to-c.md).
