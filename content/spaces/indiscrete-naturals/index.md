---
name: Countably infinite indiscrete space
aliases: []
family: indiscrete-spaces
hypothesis:
- nontrivial
hypothesis_phrase: $X$ has at least two points
order: 3
example: the natural numbers $\mathbb{N}$
example_name: countably infinite indiscrete space
witness:
  X: WithTopology (ℕ) ⊤
cross_ids:
  steen-seebach:
  - 4
  pi-base: S000193
construction: base
lean:
  module: TopologyByExample.Theorems.MetricAndDimension.Bundle01
forms:
  subject: the countably infinite indiscrete space
---
## Definition

The **countably infinite indiscrete space** is the natural numbers $\mathbb{N}$ with the indiscrete topology: the only open sets are the empty set and the whole space.

## Description

It belongs to the [family of indiscrete spaces](../../families/indiscrete-spaces/index.md).
