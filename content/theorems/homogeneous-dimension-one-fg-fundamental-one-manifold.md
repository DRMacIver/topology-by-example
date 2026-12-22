---
name: Local real coordinates from finite generation of the fundamental group
kind: implication
hypotheses: [t2, normal, second-countable, baire, nondegenerate, connected, locally-path-connected, homogeneous, dim-at-most-one, finitely-generated-fundamental-group]
conclusion: locally-one-euclidean
status: lean
lean: TopologyByExample.PolishSpaces.charts_of_homogeneous_fg
---
## Statement

Let $X$ be a nondegenerate connected locally path connected second-countable
normal Hausdorff Baire space of [covering dimension at most one](../properties/dim-at-most-one.md).
If $X$ is [homogeneous](../properties/homogeneous.md) and has a
[finitely generated fundamental group](../properties/finitely-generated-fundamental-group.md),
then $X$ is [locally $1$-Euclidean](../properties/locally-one-euclidean.md).

## Proof

Suppose no point disconnects a connected open neighbourhood of itself. Every
nonempty open set then contains a simple closed curve. Indeed, it contains
a connected open neighbourhood, which has more than one point and has
no cut point, so [contains a circle](no-cut-point-contains-circle.md).

Choose countably many pairwise disjoint nonempty open sets $U_n$ by
repeatedly splitting a nonempty open set into two disjoint nonempty open
subsets and keeping one for the next step. In each $U_n$ take a circle $C_n$.
As in the [intersection theorem](dimension-one-abelian-circles-intersect.md),
there is a continuous map $f_n$ to the unit circle taking $C_n$ homeomorphically
onto it and constant off $U_n$.

For loops at a fixed base point, take the winding number after applying $f_n$
and reduce modulo two. The resulting homomorphisms to $\mathbb Z/2$ are all
distinct. A loop travelling along a path to $C_n$, once round it and back
along the same path gives $1$ for $f_n$ and $0$ for all the other maps.
This is impossible since the finitely many generators have only finitely
many possible images.

Thus some point disconnects a connected open neighbourhood of itself.
The [countable arc cover argument](homogeneous-dispersion-one-manifold.md)
gives local real coordinates by homogeneity and Baire category. $\blacksquare$
