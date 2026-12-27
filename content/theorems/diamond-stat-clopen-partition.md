---
name: Clopen partitions into $\sigma$-compact spaces under $\diamondsuit_{\mathrm{stat}}$
kind: general
concerns: {properties: [countably-paracompact, locally-relatively-compact, density-at-most-c, meta-lindelof, submetacompact, sigma-compact]}
axioms: [diamond-for-stationary-systems]
status: lean
lean: TopologyByExample.DiamondCovers.clopen_partition
---
## Statement

Assume [diamond for stationary systems](../axioms/diamond-for-stationary-systems.md).
Let $X$ be [countably paracompact](../properties/countably-paracompact.md)
and [locally relatively compact](../properties/locally-relatively-compact.md),
of [density at most the continuum](../properties/density-at-most-c.md).
If $X$ is [meta-Lindelöf](../properties/meta-lindelof.md) or
[submetacompact](../properties/submetacompact.md), it admits a partition
into at most $\aleph_1$ [clopen](../glossary/clopen-set.md)
[$\sigma$-compact](../properties/sigma-compact.md) subspaces.

## Proof

*Finding a small cover.* Diamond [implies GCH](diamond-stat-implies-gch.md),
so $\mathfrak c=\aleph_1$. Start with an open cover by sets with compact
closures. In the meta-Lindelöf case take a point-countable open refinement.
Every nonempty member meets the dense set, giving at most $\aleph_1$
nonempty members.

In the submetacompact case take open refining covers $\mathcal V_n$
such that each point has finite order in at least one cover. Fix $n$.
Inductively cover the points of order at most $k$ in $\mathcal V_n$
by at most $\aleph_1$ members. For the step remove the union of the
members already chosen from the closed set of points of order at most
$k+1$. The closed remainder splits according to the exact $k+1$ members
containing each point. These pieces form a discrete closed family,
since the intersection of the $k+1$ members misses every other piece.
By the [discrete family bound](gch-diamond-stat-countably-paracompact-submetacompact-implies-meta-lindelof.md)
there are at most $\aleph_1$ nonempty pieces. Choose one of the $k+1$
members for each. Taking the union of the choices over $k,n$ gives the
required small cover.

Write $(V_\beta)_{\beta<\omega_1}$ for the cover in either case, padding
with empty sets. We have open covers $(U^n_\beta)_{\beta<\omega_1}$
with $U^n_\beta\subseteq V_\beta$ such that each point belongs to only
countably many members of at least one cover. In the first case repeat
the cover itself. In the second, take a sequence of refining covers
witnessing submetacompactness, and in each group the members by a chosen
$V_\beta$ containing them, taking the union in each group.

*Boundary points.* Put $X_\alpha=\bigcup_{\beta<\alpha}V_\beta$.
Suppose the set of stages at which $X_\alpha$ is not closed is
[stationary](../glossary/club-and-stationary-sets.md). At each such
stage choose $x_\alpha\in\overline{X_\alpha}\setminus X_\alpha$.
For some fixed $n$ the set of stages with
$B_\alpha=\{\beta:x_\alpha\in U^n_\beta\}$ countable is stationary,
since the intersection of countably many clubs is club. Intersect this
set with the club of limit ordinals closed under these countable sets,
so that $B_\alpha\subseteq\alpha'$ for selected $\alpha<\alpha'$.
Call the resulting stationary set $T$. Each $U^n_\beta$ contains at most
one selected point, since $x_{\alpha'}\in V_\beta$ requires
$\beta\ge\alpha'$. An open set meeting $\overline{\{x_\alpha\}}$
contains $x_\alpha$. Thus the point closures form a discrete family.

For $h:\omega_1\to\mathbb N$ put
$$
L_\alpha(h,k)=\bigcup\{V_\beta:\beta<\alpha,\ h(\beta)\le k\}.
$$
Given any colouring $f:T\to\mathbb N$, there is an $h$ for which
$x_\alpha\notin\overline{L_\alpha(h,f(\alpha))}$ throughout $T$.
Indeed, the [expansion by colours](gch-diamond-stat-countably-paracompact-submetacompact-implies-meta-lindelof.md)
gives locally finite open sets $O_k$ with $x_\alpha\in O_{f(\alpha)}$.
Take $h(\beta)$ greater than every $k$ for which $O_k$ meets
$\overline{V_\beta}$, possible by compactness. Then $O_{f(\alpha)}$
misses $L_\alpha(h,f(\alpha))$.

Conversely fix $h$. For a club of $\alpha$, every point of
$\overline{X_\alpha}$ belongs to some $\overline{L_\alpha(h,k)}$.
To see this, the complements of $\bigcup_{h(\beta)\le k}V_\beta$
decrease to the empty set. By [countable paracompactness](countably-paracompact-decreasing-closed-sets.md)
expand them to open sets $G_k$ whose closures have empty intersection.
For each $\beta,k$ cover $\overline{V_\beta}\setminus G_k$ by finitely
many $V_\gamma$ with $h(\gamma)\le k$. On a club of stages all indices
chosen for $\beta<\alpha$ are below $\alpha$. There
$X_\alpha\subseteq G_k\cup L_\alpha(h,k)$ for every $k$. For each point
in the closure choose $k$ whose $\overline{G_k}$ misses it.

Use diamond for the constant stationary system $T$ to guess $h$ below
each $\alpha\in T$, decoding non-natural values as zero. Colour $\alpha$
by the least $k$ whose guessed $\overline{L_\alpha(h,k)}$ contains
$x_\alpha$, using zero if none exists. Take the function $h$ supplied
by the first argument for this colouring. A correct guess on the club
from the second argument contradicts the first.

*The pieces.* There is therefore a club of $\alpha$ with $X_\alpha$
clopen. Assign every point to the first such stage containing it.
At each club stage the union of the earlier club stages is clopen.
It is empty, has a last stage, or equals the initial union at their
supremum, which belongs to the club. The pieces are thus clopen.
Each piece is closed and covered by the countably many compact
$\overline{V_\beta}$ below its stage, so it is $\sigma$-compact. $\blacksquare$
