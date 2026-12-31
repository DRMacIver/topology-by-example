---
name: Properness of the action on the triangle tiling
kind: general
status: lean
lean: TopologyByExample.TriangleGroups.Signature.proper
---
## Statement

For the [triangle group](triangle-group-reduction.md) acting on its
sheet $P$ and compact sets $K,L\subseteq P$, only finitely many
$w\in W$ satisfy $wK\cap L\ne\varnothing$.

## Proof

Each $p\in P$ can be carried into the closed triangle $T$ by a group element
$u$. In a neighbourhood of $up$ only elements of the finite wall
subgroup $S(up)$ are needed to finish the reduction, as in the
[tiling theorem](triangle-group-tiling.md). Hence a finite list of
elements suffices to bring points near $p$ into $T$. By compactness a
single finite list suffices on $K$.

Every element sending a point of $K$ into $T$ differs from one on the
list by left multiplication by a member of a wall subgroup, by the
tiling theorem. All these subgroups together form a finite set of
elements, since there are only finitely many choices of walls.
Thus the set $A_K$ of elements carrying some point of $K$ into $T$
is finite, and likewise for $A_L$. If $wx\in L$ for $x\in K$,
choose $u$ carrying $wx$ into $T$. Then $u\in A_L$, $uw\in A_K$
and $w\in A_L^{-1}A_K$. $\blacksquare$
