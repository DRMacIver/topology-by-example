---
value: true
status: lean
lean: TopologyByExample.WindowCone.Concrete.collectionwiseHausdorff
---
## Proof

Let $D$ be closed and discrete in $X$. We first give disjoint open
neighbourhoods to the part in the window cylinders and the part
outside. This will leave only countable sets to separate within
pairwise disjoint open pieces.

*The countable parts.* Write $P_\alpha=W_\alpha\times(0,1]$,
$A=D\cap\bigcup_\alpha P_\alpha$ and $C=D\setminus A$. The set $D$
meets each $P_\alpha$ and the part below height $1$ in a closed
discrete subset of that subspace. Each of these
[subspaces is Lindelöf](metacompact.md), so each intersection is
[countable](../../theorems/lindelof-implies-countable-extent.md).
In particular $C$ is countable, since every point at height $1$ lies
in some $P_\alpha$.

*Separating the two parts.* Work in the full compact Hausdorff cone
$K=C_u(L)$. Let $B$ consist of the horizontal coordinates of the
positive-height points of $C$. It is countable and misses the open set
$W$, so $\overline B$ also misses $W$. The open cylinder
$$
S=(L\setminus\overline B)\times(0,1]
$$
contains $A$ and misses $C$, hence misses its closure in $K$. The
[complementary intervals in $L$](index.md) make
$L\setminus\overline B$ σ-compact. Taking products of its compact
pieces with $[1/n,1]$ for $n\ge1$ shows that $S$ is σ-compact, hence
[Lindelöf](../../theorems/sigma-compact-implies-lindelof.md).
Also $C$ misses the closure of $A$ in $K$, since $D$ is discrete.

By regularity of $K$, cover $C$ by countably many open sets $U_n$
whose closures miss $A$. Cover $S$ by countably many open sets $V_n$
whose closures miss $C$, using Lindelöfness. Pad either family with
empty sets if necessary. The open sets
$$
U=\bigcup_n\left(U_n\setminus\bigcup_{k\le n}\overline{V_k}\right),
\qquad
V=\bigcup_n\left(V_n\setminus\bigcup_{k\le n}\overline{U_k}\right)
$$
contain $C$ and $A$ respectively. They are disjoint, since of any
two terms on opposite sides the one with larger index excludes the
other, and terms with equal indices exclude each other.

*Separating the points.* The pairwise disjoint open sets $U\cap X$
and $V\cap P_\alpha$ cover $D$, and each meets $D$ in a countable
set. In each piece enumerate those points without repetitions, using a
finite list when appropriate. Give each point an open neighbourhood
in the piece whose closure there misses all the other listed points,
using discreteness and regularity. Subtract the closures of the
finitely many earlier neighbourhoods from each neighbourhood. The
remaining sets are open in $X$, still contain their respective points
and are pairwise disjoint. $\blacksquare$
