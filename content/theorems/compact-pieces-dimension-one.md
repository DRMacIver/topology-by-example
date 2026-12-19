---
name: Dimension at most one after deleting compact totally disconnected pieces
kind: general
concerns:
  properties: [sigma-compact, regular, t1, totally-disconnected, compact, dim-at-most-one]
status: lean
lean: TopologyByExample.PolishSpaces.dimAtMostOne_of_compact_pieces
---
## Statement

Let $X$ be [σ-compact](../properties/sigma-compact.md),
[regular](../properties/regular.md) and [$T_1$](../properties/t1.md).
Suppose that deleting a countable family of [compact](../properties/compact.md)
[totally disconnected](../properties/totally-disconnected.md) sets $K_n$
leaves a totally disconnected subspace. Then $X$ has
[covering dimension at most one](../properties/dim-at-most-one.md).

## Proof

Fix a finite open cover $U_1,\ldots,U_m$. We construct pairwise
disjoint closed sets $C_i\subseteq U_i$, initially empty, enlarging
them at successive stages so that the interiors of the new sets cover
the old ones and the next compact set $K_n$.

At stage $n$, replace each $U_i$ temporarily by
$U_i\setminus\bigcup_{j\ne i}C_j$. These sets still cover $X$.
The compact Hausdorff totally disconnected space $K_n$ is
zero-dimensional, so it has a finite clopen partition subordinate to
the modified cover. Group the pieces by index and adjoin each group
to the corresponding $C_i$. The enlarged sets are still closed,
disjoint and contained in their respective $U_i$. Since $X$ is
regular and Lindelöf it is normal, so we can enlarge them once more
to pairwise disjoint closed neighbourhoods inside the $U_i$.

For each $i$ let $H_i$ be the union of the successive interiors.
These open sets are pairwise disjoint and together cover all the $K_n$.
The closed remainder is σ-compact and totally disconnected, hence
[zero-dimensional](sigma-compact-regular-t1-punctiform-implies-zero-dimensional.md).
It admits a disjoint clopen refinement of the original cover, since it
is Lindelöf. Group the pieces by index and use normality again to enlarge
them to pairwise disjoint open sets $G_i\subseteq U_i$ in $X$. Now
$G_i\cup H_i$ form an open refinement of multiplicity at most two.
$\blacksquare$
