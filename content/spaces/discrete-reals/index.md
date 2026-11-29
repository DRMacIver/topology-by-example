---
name: Uncountable discrete space (the real line, discrete)
aliases: [discrete topology on ℝ, uncountable discrete topology]
cross_ids:
  steen-seebach: [3]
  pi-base: S000003
construction: base
lean:
  type: WithDiscreteTopology ℝ
  module: Mathlib.Topology.Order
---
## Definition

The set $\mathbb{R}$ of real numbers with the discrete topology: every subset
is open.

## Description

The simplest metrizable space that is not second countable. Only the
cardinality of $\mathbb{R}$ matters (any uncountable set would do; the book's
Example 3 allows any uncountable set, π-Base fixes $\mathbb{R}$). In Lean it is
`WithDiscreteTopology ℝ`, a copy of `ℝ` carrying the discrete topology.
