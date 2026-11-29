---
name: Sorgenfrey line
aliases: [lower limit topology, right half-open interval topology]
cross_ids:
  steen-seebach: [51]
  pi-base: S000043
construction: base
lean:
  type: TopologyByExample.SorgenfreyLine
  module: TopologyByExample.Spaces.SorgenfreyLine
---
## Definition

The set $\mathbb{R}$ with the topology whose base is the family of half-open
intervals $[a, b) = \{x : a \le x < b\}$, $a < b$. (The intervals form a base
for a topology because the intersection of two of them is empty or again such
an interval.)

## Description

The standard example of a first countable, separable, Lindelöf Hausdorff space
that is not second countable, hence not metrizable. The book calls it the right
half-open interval topology (Example 51). Its square is the
[Sorgenfrey plane](../sorgenfrey-plane/index.md).

In Lean it is `TopologyByExample.SorgenfreyLine` (notation ℝₗ), adapted from
Mathlib's `Counterexamples/SorgenfreyLine.lean`; every value asserted here is
verified there. We add the Lindelöf property and direct proofs that the line is
not second countable and not metrizable.
