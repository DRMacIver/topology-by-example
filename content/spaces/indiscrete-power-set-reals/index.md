---
name: Indiscrete power set of the reals
aliases: []
family: indiscrete-spaces
hypothesis: [nontrivial]
hypothesis_phrase: $X$ has at least two points
order: 6
witness:
  X: WithTopology (Set ℝ) ⊤
witness_proofs:
  nontrivial: TopologyByExample.HasCofiniteTopology.indiscrete_nontrivial
example: the power set of the reals $\mathcal P(\mathbb R)$
example_name: the indiscrete power set of the reals
construction: base
lean:
  module: TopologyByExample.Theorems.SetTheoretic.Bundle08
forms:
  subject: the indiscrete power set of the reals
---
## Definition

Equip $\mathcal P(\mathbb R)$ with the [indiscrete topology](../../families/indiscrete-spaces/index.md).
The open sets are the empty set and the whole space.

## Description

The indiscrete power set of the reals has [cardinality $2^{\mathfrak c}$](cardinality-2-to-c.md).
