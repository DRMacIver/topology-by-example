---
name: "Cocountable-filter theta space"
construction: base
lean:
  type: "TopologyByExample.ThetaSpace.TP (Filter.cocountable : Filter ℝ)"
  module: TopologyByExample.Spaces.ThetaSpace
forms:
  subject: the cocountable-filter theta space
---
## Definition

Take two distinct endpoints $p_0, p_1$ joined by continuum many open arcs indexed by $\mathbb{R}$, where each arc is homeomorphic to $(0, 1)$. Basic neighbourhoods of interior arc points are open intervals in that arc, while basic neighbourhoods of an endpoint contain that endpoint together with initial (respectively final) segments of all arcs outside a countable subset of $\mathbb{R}$.

## Description

The cocountable-filter theta space is [locally injectively path connected](locally-injectively-path-connected.md), has [KC square](kc-square.md), and is [not Hausdorff](t2.md).
