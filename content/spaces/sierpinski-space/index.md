---
name: Sierpiński space
aliases: [Sierpinski space]
cross_ids:
  steen-seebach: [11]
  pi-base: S000010
construction: base
lean:
  type: Prop
  module: Mathlib.Topology.Order
---
## Definition

The two-point set $\{0, 1\}$ whose open sets are $\emptyset$, $\{1\}$ and
$\{0, 1\}$.

## Description

The smallest space that is T₀ but not T₁. In Lean it is `Prop` with Mathlib's
`sierpinskiSpace`, whose open sets are $\emptyset$, $\{\mathrm{True}\}$ and
everything (so `True` plays the role of $1$). It is the S1 base space for the
row with every countability property but not Hausdorff (hence not
metrizable). The two-point indiscrete space has the same S1 row; we prefer the
Sierpiński space because it is T₀ and is in Mathlib under its own name.
