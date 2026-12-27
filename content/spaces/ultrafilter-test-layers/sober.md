---
value: true
status: lean
lean: TopologyByExample.TestLayerColumns.sober
---
The $K_i$ are pairwise disjoint. For $i\ne j$ choose a colouring $c$
with $c(i)\ne c(j)$. No matching test contains both $(i,c)$ and
$(j,c)$, so $A_{i,c}$ and $A_{j,c}$ are disjoint. Thus each fibre
of the [continuous retraction](extremally-disconnected.md) $r:X\to Q$
consists of one upper point and at most one lower point.

The space $Q$ is Hausdorff, since a set belonging to one ultrafilter
and its complement belonging to another separate the two by basic
clopens. The retraction therefore distinguishes points in different
fibres, and the open set $Q$ distinguishes the two points of any
two-point fibre. Thus $X$ is $T_0$.

Every irreducible closed set $F$ has irreducible image in $Q$, hence
lies in one fibre. If $F$ contains the upper point, it is the closure
of that point, since every neighbourhood of the lower point in that
fibre contains the upper point. Otherwise $F$ is a closed singleton.
The generic point is unique by $T_0$. $\blacksquare$

In particular $X$ is [well-filtered](../../theorems/sober-implies-well-filtered.md).
