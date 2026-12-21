---
value: true
status: lean
lean: TopologyByExample.TaggedChain.compactOpen
---
## Proof

Write $p\rightsquigarrow q$ if every neighbourhood of $q$ contains
$p$. In $L$ the closed points are exactly the $b_x$, since
$x\rightsquigarrow a_x\rightsquigarrow b_x$ and each $b_x$ can be
deleted from $L$ leaving an open set. After deleting $B$ the closed
points are exactly the $a_x$, by the same argument.

We have $a_y\rightsquigarrow b_x$ precisely when $y\le x$. Indeed
$K\cup\{a_z:z\le x\}\cup\{b_x\}$ is open. Thus the sets of points
of $B$ to which the $a_y$ specialize recover the well-order on $A$
by reverse inclusion. Every homeomorphism of $L$ fixes $A$ pointwise
since a well-order has no nonidentity automorphism. The distinct
initial segments then distinguish all the $b_x$. Finally for $z\in K$,
$z\rightsquigarrow a_y$ holds precisely when $z\rightsquigarrow y$
in $K$, since one can adjoin $a_y$ to any open neighbourhood of $y$
in $K$. These specializations distinguish the points of the
[$T_0$ space $K$](../ordinal-layers/t0.md). Hence $L$ is rigid.

In $X$ the points of $T$ are comparable with every point.
Distinct tags in the same layer are incomparable. For each $z\in K$
there is some $y\in K$ with $z\not\rightsquigarrow y$, since the
[auxiliary points are closed in $K$ and distinct original points are incomparable](../ordinal-layers/t0.md).
Then $z$ and $a_y$ are incomparable as $K$ is open in $L$.
Consequently every homeomorphism preserves both $L$ and $T$.

Restriction embeds the homeomorphism group into the product of the
groups on $L$ and $T$ with their compact-open topologies. Indeed a
compact set in either subspace is compact in $X$, and a relatively
open set is the trace of an open set of $X$, giving continuity of
restriction. Conversely a compact set in $X$ meets $L$ in a compact
set since $L$ is closed, and meets $T$ in a compact set since $T$
is [Noetherian](../nat-top-scott/noetherian.md). Each compact-open
condition therefore splits into one on each restriction. The first
group is trivial and the second is a [topological group by Noetherianity](../../theorems/noetherian-implies-compact-open-homeo-group.md).
Their product and its subgroups are topological groups. $\blacksquare$
