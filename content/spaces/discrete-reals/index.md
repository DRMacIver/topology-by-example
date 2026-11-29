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
references:
  - {source: steen-seebach-2e, locator: "Example 3", note: "the discrete topology on an arbitrary uncountable set"}
---
## Definition

The set $\mathbb{R}$ of real numbers with the discrete topology: every subset
is open.

## Description

The simplest metrizable space that is not second countable. Only the
cardinality of $\mathbb{R}$ matters (any uncountable set would do).
