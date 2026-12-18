---
name: "Finite fundamental groups force vanishing first homology"
kind: implication
hypotheses: [t2, normal, dim-at-most-one, finite-fundamental-group]
conclusion: trivial-first-homology
status: lean
lean: TopologyByExample.DendriteCriteria.trivial_of_finite
---
## Statement

A normal Hausdorff space $X$ of dimension at most one with finite
fundamental groups has $H_1(X;\mathbb Z)=0$.

## Proof

Finite fundamental groups
[exclude circles](dimension-one-finite-pi-no-circle.md), so all
[positive homology vanishes](no-circle-positive-homology.md). $\blacksquare$
