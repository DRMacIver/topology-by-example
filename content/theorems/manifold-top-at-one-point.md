---
name: A nonzero top class meets every point
kind: general
concerns: {properties: [topological-manifold, connected, acyclic]}
status: lean
lean: TopologyByExample.LocalModels.Fundamental.top_detected_at
---
## Statement

Let $X$ be connected, Hausdorff and locally homeomorphic to
$\mathbb R^d$ with $d\ge 2$. Over any field a top homology class
which comes from $X\setminus\{x\}$ for some $x\in X$ is zero.

## Proof

Say that a class avoids a set if it has a representative cycle in
its complement. Take a chart $U$ homeomorphic to $\mathbb R^d$,
a closed ball $B$ in those coordinates, and a point $p\in B$.
For the cover by $U,X\setminus B$, the boundary in Mayer–Vietoris
vanishes precisely on classes avoiding $B$, because $H_d(U)=0$.
The same is true with $B$ replaced by $\{p\}$.

The [naturality square](mayer-vietoris-boundary-naturality.md) for
the identity of $X$ compares these two boundaries by inclusion
$U\setminus B\to U\setminus\{p\}$. It induces an isomorphism since
both spaces retract radially onto the same large sphere about $p$.
Thus a class avoids $p$ if and only if it avoids $B$.

The set of points the class avoids is therefore both open and closed.
If it contains one point it contains all points by connectedness,
so [point detection](manifold-top-point-detection.md) gives zero.
$\blacksquare$
