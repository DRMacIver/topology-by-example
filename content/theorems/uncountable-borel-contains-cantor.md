---
name: 'Every uncountable Borel set in a Polish space contains a Cantor set'
kind: general
concerns:
  spaces: [cantor-set]
  properties: [polish]
status: lean
lean: TopologyByExample.IdealForcing.contains_cantor
---
## Statement

Every uncountable Borel subset $B$ of a [Polish space](../properties/polish.md)
$X$ contains the image of a continuous injection from $2^{\mathbb N}$.
This image is a copy of Cantor space by compactness and Hausdorffness.

## Proof

The set $B$ is [analytic](../glossary/analytic-and-projective-sets.md).
Write $B=f[Y]$ with $Y$ Polish and $f\colon Y\to X$ continuous, and
fix a complete compatible metric on $Y$.

If $V$ is open in $Y$ with $f[V]$ uncountable, there are two distinct
points of $f[V]$ every neighbourhood of which meets $f[V]$ uncountably.
Indeed, take a countable base of $X$. The points of $f[V]$ failing
this condition lie in the union of the basic open sets meeting $f[V]$
countably. This accounts for only countably many points.
Choose disjoint open neighbourhoods of the
two points. Inside $V$, the preimage of each neighbourhood has
uncountable image. Cover each such open part of $V$ by countably many
open balls of arbitrarily small prescribed maximum diameter with
closures in that part. Some ball on each side has uncountable image.

Starting with $V=Y$, repeat this operation on a binary tree, requiring
diameter at most $2^{-n}$ at depth $n>0$. Each branch gives a unique
point of $Y$ in the successive closures of the chosen balls by completeness and
shrinking diameters. The resulting map from $2^{\mathbb N}$ to $Y$ is
continuous by the diameter bounds. Its composite with $f$ is injective
by disjointness of the target neighbourhoods at the first split. $\blacksquare$
