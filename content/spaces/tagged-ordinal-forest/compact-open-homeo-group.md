---
value: true
status: lean
lean: TopologyByExample.TaggedForest.compactOpen
---
## Proof

Write $p\rightsquigarrow q$ if every neighbourhood of $q$ contains $p$.
In $L$ the closed points are precisely the comparison points. Each
$c_{xy}$ can be deleted leaving an open set, and
$x\rightsquigarrow a_x\rightsquigarrow c_{xx}$ and
$b_x\rightsquigarrow c_{xx}$. After deleting the comparison points,
the relatively closed points are exactly the tags. In $L$ each
$\{b_y\}$ is open, while every neighbourhood of $a_x$ contains $x$.
Thus the two families of
tags are preserved by every homeomorphism of $L$.

A pair $a_x,b_y$ has a common specialization precisely when $x\le y$,
and then the only one is $c_{xy}$. This follows from the
[open neighbourhoods](coherent.md) of the added points. The sets
of right tags paired with each $a_x$ are the final segments starting
at $x$, so reverse inclusion recovers the well-order on the left tags.
It follows that every homeomorphism fixes the left tags, since a
well-order has no nonidentity automorphism. The right tags are then
fixed by their distinct initial segments, and each comparison point
by its pair of tags.

For $z\in K$, the relation $z\rightsquigarrow a_x$ holds precisely
when $z\rightsquigarrow x$ in $K$, since one can adjoin $a_x$ to
any open neighbourhood of $x$ in $K$. These relations distinguish
the points of the [$T_0$ space $K$](../ordinal-forest-chain/t0.md).
This proves rigidity of $L$.

In $X$ the points comparable with every point are precisely those
of $T$. Indeed a point of $K$ is incomparable with a right tag,
each tag is incomparable with every other tag, and $c_{xy}$ is
incomparable with any $a_z$ for $z\ne x$. Every homeomorphism thus
preserves the two subspaces. Restriction embeds the group into
$\mathrm{Homeo}(L)\times\mathrm{Homeo}(T)$ with the compact-open
topologies. A compact set in either subspace is compact in $X$,
and its relatively open target is the trace of an open subset of
$X$. Conversely, a compact set of $X$ has compact traces on both
$L$ and $T$ by closedness and [Noetherianity](../nat-top-scott/noetherian.md)
respectively. Thus a compact-open condition is equivalent to the
two conditions on the restrictions. The first factor is trivial and
the second is a [topological group](../../theorems/noetherian-implies-compact-open-homeo-group.md),
so the subgroup is a topological group. $\blacksquare$
