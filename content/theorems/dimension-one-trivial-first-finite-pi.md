---
name: "Vanishing first homology forces finite fundamental groups"
kind: implication
hypotheses: [t2, normal, dim-at-most-one, trivial-first-homology]
conclusion: finite-fundamental-group
status: lean
lean: TopologyByExample.DendriteCriteria.finite_of_trivial
---
## Statement

In a normal Hausdorff space $X$ of dimension at most one,
$H_1(X;\mathbb Z)=0$ implies that all fundamental groups are finite.

## Proof

There are [no embedded circles](dimension-one-homology-detects-circles.md).
Each path component is therefore
[weakly contractible](no-circle-weak-contraction.md) and hence
[simply connected](weakly-contractible-implies-simply-connected.md).
Every based loop contracts in its component. $\blacksquare$
