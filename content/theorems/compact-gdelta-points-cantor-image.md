---
name: A Cantor image inside an uncountable compact space with $G_\delta$ points
kind: general
concerns:
  properties: [compact, gdelta-points, countable, contains-cantor-set]
status: lean
lean: TopologyByExample.CompactBlockers.cantor_of_uncountable
---
## Statement

Every uncountable [compact](../properties/compact.md) space $X$ with
[$G_\delta$ points](../properties/gdelta-points.md) has a closed
subspace admitting a continuous surjection onto
[Cantor space](../spaces/cantor-set/index.md).

## Proof

Use the ranks from the
[finite transversal argument](small-compact-finite-transversal.md).
At ordinal stage $\alpha$ give rank $\alpha$ to a previously unranked
closed set $H$ if there is a finite $B\subseteq H$ such that every
nonempty closed subset of $H$ missing $B$ has already received a rank.

Every ranked closed set is countable. Indeed, the finite set $B$
is a $G_\delta$, since finite unions of $G_\delta$ sets are $G_\delta$.
Write $B=\bigcap_n U_n$ with $U_n$ open. Each nonempty $H\setminus U_n$
has smaller rank, so by induction it is countable. Now
$$
H=B\cup\bigcup_n(H\setminus U_n)
$$
is countable as well.

Thus $X$ never receives a rank. By the splitting argument in the
finite transversal theorem, every closed set that never receives a
rank contains two disjoint closed sets with the same property.
Starting with $H_\varnothing=X$, choose such children $H_{s0},H_{s1}$
of $H_s$ for each finite binary word $s$.

Put $F=\bigcap_n\bigcup_{|s|=n}H_s$. This is closed, since each
level is finite. A point of $F$ belongs to one node at each level
and these nodes determine a branch. The branch map
$F\to\{0,1\}^{\mathbb N}$ is continuous. Indeed, the preimage of the
cylinder with prefix $s$ is $F\cap H_s$, closed with closed complement
in $F$ by the other nodes at the same level. Every branch is attained
by compactness applied to the corresponding decreasing sequence of
nonempty closed sets. $\blacksquare$
