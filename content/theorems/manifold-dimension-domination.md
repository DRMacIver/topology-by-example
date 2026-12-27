---
name: Homotopy domination bounds the dimension of a closed manifold
kind: general
concerns: {properties: [compact, topological-manifold, acyclic]}
status: lean
lean: TopologyByExample.LocalModels.dimension_le_of_dominated
---
## Statement

Suppose $X$ and $Y$ are Hausdorff spaces locally homeomorphic
to $\mathbb R^d$ and $\mathbb R^k$ respectively, with $d,k\ge2$.
Suppose $X$ is nonempty and compact. If maps $f:X\to Y$ and
$g:Y\to X$ are continuous and $g\circ f$ is homotopic to the
identity on $X$, then $d\le k$.

## Proof

The [top homology of $X$ modulo two](compact-manifold-mod-two-top-homology.md)
is nonzero. Since $g_*f_*$ is the identity, a nonzero class
maps to a nonzero class of $H_d(Y;\mathbb F_2)$. This is
[impossible above dimension $k$](manifold-homology-dimension.md).
$\blacksquare$
