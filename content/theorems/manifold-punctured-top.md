---
name: Removing a point kills top homology
kind: general
concerns: {properties: [topological-manifold, connected, acyclic]}
status: lean
lean: TopologyByExample.LocalModels.Fundamental.punctured_top
---
## Statement

Suppose $X$ is connected, Hausdorff and locally homeomorphic to
$\mathbb R^d$ with $d\ge 2$. For every field $F$ and every $x\in X$,
$$
H_d(X\setminus\{x\};F)=0.
$$

## Proof

Inclusion into $X$ gives an
[injection](manifold-compact-complement-injects.md) since the singleton
is compact and contained in a chart. But
[every class in its image vanishes](manifold-top-at-one-point.md).
$\blacksquare$
