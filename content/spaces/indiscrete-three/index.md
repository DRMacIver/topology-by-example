---
name: Three-point indiscrete space
aliases: []
family: indiscrete-spaces
hypothesis:
- nontrivial
hypothesis_phrase: $X$ has at least two points
order: 2
example: the three-point set $\{0,1,2\}$
example_name: three-point indiscrete space
witness:
  X: WithTopology (Fin 3) ⊤
witness_proofs:
  nontrivial: "(WithTopology.equiv (Fin 3) ⊤).nontrivial"
cross_ids:
  steen-seebach:
  - 4
  pi-base: S000190
construction: base
lean:
  module: TopologyByExample.Theorems.MetricAndDimension.Bundle01
forms:
  subject: the three-point indiscrete space
---
## Definition

The **three-point indiscrete space** is the three-point set $\{0,1,2\}$ with the indiscrete topology: the only open sets are the empty set and the whole space.

## Description

It belongs to the [family of indiscrete spaces](../../families/indiscrete-spaces/index.md).
