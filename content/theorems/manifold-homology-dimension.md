---
name: Vanishing homology above the manifold dimension
kind: general
concerns: {properties: [topological-manifold, acyclic, rationally-acyclic]}
status: lean
lean: TopologyByExample.LocalModels.Fundamental.above_dimension
---
## Statement

Suppose $X$ is Hausdorff and locally homeomorphic to $\mathbb R^d$
with $d\ge 2$. For every field $F$ and $j>d$, $H_j(X;F)=0$.

## Proof

At each $x$ cover $X$ by a chart $U$ homeomorphic to $\mathbb R^d$
about $x$ and the punctured space $X\setminus\{x\}$. Their intersection
retracts to a $(d-1)$-sphere, whose homology in degree $j-1$ vanishes.
Since $U$ is contractible, Mayer–Vietoris shows every class comes from
the punctured space. This holds for each $x$, so
[point detection](manifold-top-point-detection.md) finishes the proof.
$\blacksquare$
