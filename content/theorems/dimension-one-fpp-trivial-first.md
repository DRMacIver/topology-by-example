---
name: "Fixed points force vanishing first homology in dimension one"
kind: implication
hypotheses: [t2, normal, dim-at-most-one, fixed-point-property]
conclusion: trivial-first-homology
status: lean
lean: TopologyByExample.DendriteCriteria.trivial_of_fpp
---
## Statement

A normal Hausdorff space $X$ of dimension at most one with the
[fixed-point property](../properties/fixed-point-property.md)
has $H_1(X;\mathbb Z)=0$.

## Proof

An embedded circle would be a retract by
[circle extension](circle-extension-dimension-one.md). Retracting
and then rotating by half a turn would give a continuous self-map
of $X$ without a fixed point. Thus $X$ contains no circle, so its
[positive homology vanishes](no-circle-positive-homology.md). $\blacksquare$
