---
name: "Recognising the fixed-point property for Peano curves"
kind: implication
hypotheses: [metrizable, dim-at-most-one, connected, compact, locally-connected, trivial-first-homology, ~empty-space-property]
conclusion: fixed-point-property
status: lean
lean: TopologyByExample.DendriteCriteria.fixedPoint_of_trivial
---
## Statement

A nonempty compact connected locally connected metrizable space $X$
of dimension at most one with $H_1(X;\mathbb Z)=0$ has the
[fixed-point property](../properties/fixed-point-property.md).

## Proof

There is [no embedded circle](dimension-one-homology-detects-circles.md).
The [fixed-point theorem for dendrites](dendrite-fixed-point.md) applies. $\blacksquare$
