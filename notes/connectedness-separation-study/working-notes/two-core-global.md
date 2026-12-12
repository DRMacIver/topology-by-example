# Countable witnesses for all cuts through a perfect set

The [quasicomponent argument](two-core-kernel.md) gave a colouring for
cuts lying in a prescribed countable set. Here we remove that restriction.
This is informal. It gives disjoint transversals for a class of separators,
and a simultaneous conclusion about quasicomponents.

Let $X$ be a nontrivial Polish biconnected space without a dispersion
point. Let $L$ be a closed perfect subset with the property
$$
\text{if }U\text{ is open with countable boundary and meets }L,
\text{ then }\overline U\text{ contains a closed candidate}.
$$
A candidate is a space of the same kind as $X$. The perfect set of
the preceding argument has this property under the exclusions there.
The argument below only needs the displayed implication.

**Claim.** There is a countable list of countably infinite subsets of
$X$ such that whenever $P,Q$ are disjoint open sets with countable
boundaries both meeting $L$, the set
$$
S(P,Q)=\overline P\cap\overline Q
$$
contains one of the listed sets. Neither the boundaries nor their
union over all pairs need be specified in advance.

## The diagonal with varying boundaries

Each $S(P,Q)$ is countable since it is contained in both boundaries.
It is infinite since the two closed candidates in the closures must
still meet after any finite deletion, by
[finite removal](../../../lean/TopologyByExample/Theorems/CompactBiconnectedObstructions.lean#L508)
and biconnectedness.

Code each open set by a binary sequence selecting members of a countable
base of $X$ with union that set. Take the subspace of pairs of codes
satisfying the hypotheses. For each nonempty basic neighbourhood $W$
of codes put
$$
I_W=\bigcap_{s\in W} S(P_s,Q_s).
$$
We show that the infinite $I_W$ suffice.

Otherwise take a code $s$ having no basic neighbourhood with infinite
$I_W$. Choose a decreasing basic neighbourhood base $W_j$ at $s$,
requiring already in $W_0$ a fixed selected basic open meeting $L$
on each side. Enumerate **only**
$S(P_s,Q_s)\setminus I_{W_0}$ as $d_n$ without repetition.
For each $n$ take the largest $j\le n$ with $d_n\notin I_{W_j}$ and
choose $s_n\in W_j$ with $d_n\notin S(P_{s_n},Q_{s_n})$. Each fixed
$I_{W_k}$ is finite, so the selected indices tend to infinity and
$s_n\to s$.

Set
$$
P_* = P_s\cap\bigcap_n P_{s_n},\qquad
Q_* = Q_s\cap\bigcap_n Q_{s_n}.
$$
These sets still meet $L$ by the two fixed opens. They are open.
At any point of $P_*$ a selected basic open at the limit code
contains that point and is selected at all sufficiently late codes.
Intersect with the finitely many earlier open conditions. The same
argument works for $Q_*$.

Their boundaries are countable. Indeed a point of $\partial P_*$ lies
in the closure of every factor but misses at least one factor since
$P_*$ is open. Thus it is on one of the countably many boundaries.
This is the step that permits different deleted sets at different
codes. Now $S(P_*,Q_*)\subseteq I_{W_0}$, a contradiction. There
are only countably many basic neighbourhoods, proving the claim.

## Intersections of cuts

Say that a closed countable set splits $L$ if its complement has a
clopen partition with both sides meeting $L$. For **any two** such
sets $S,T$, even if they split different pairs of points, $S\cap T$
contains a listed set.

Indeed intersect the two open sides for $S$ with the two for $T$.
Every row and column of this array has a cell meeting $L$, since a
nonempty relatively open part of a perfect Polish space is uncountable.
Thus two opposite cells meet $L$. They are open with countable
boundaries. The intersection of their closures is contained in
$S\cap T$, so the claim applies.

More generally, for any finite number of these partitions, if two
points of $L$ survive all deletions and are on opposite sides at every
partition, the intersection of all the deleted sets contains a listed
set. Use the two cells containing those points. There is no assertion
that arbitrary finite collections admit such opposite points.

## Colours and the location of the witnesses

Give each listed set infinitely many points of each natural-number
colour by a countable schedule choosing fresh points. Let $F_i$ consist
of the points assigned colour $i$. These countable sets are disjoint.
Every closed countable set splitting $L$ meets every $F_i$ infinitely.

One can even fix **any one** closed countable set $S$ splitting $L$
and replace the $F_i$ by $F_i\cap S$ for this last conclusion, by the
intersection argument. In particular, after any countable deletion
missing one of these restricted colour classes, all surviving points
of $L$ are in one quasicomponent. Otherwise intersect the ambient
closures of the two separating sides. The closures cover $X$ by
density, and their intersection is a closed subset of the deletion
splitting $L$.

## Simultaneous control on closed regions

Use the original unrestricted $F_i$. Extend them to a partition $X_i$
of $X$ such that each $X_i$ meets every uncountable closed subset of
$X$. For completeness, there are at most continuum many closed sets
by second countability, and each uncountable closed set in a Polish
space has cardinality continuum. Enumerate the requirements consisting
of such a set and a colour in an order of type at most the initial
ordinal of the continuum. At each step choose a point not previously
used and outside the countable reserved set. Assign leftover points
arbitrarily. Every $X_i$ is dense in $X$ and $X_i\cap L$ is dense
in $L$, by applying the property inside nonempty relatively open sets.

For every open $U$ with countable boundary, all points of
$X_i\cap L\cap U$ belong to one quasicomponent of
$X_i\cap\overline U$ whenever that set of points is nonempty.
Suppose two of them are separated by a clopen partition of
$X_i\cap\overline U$. Let $C,D$ be the ambient closures of its sides.
They cover $\overline U$ by density. Their intersection is closed
and misses $X_i$, so is countable. Now
$$
P=U\setminus D,\qquad Q=U\setminus C
$$
are disjoint open sets meeting $L$. Both boundaries lie in
$\partial U\cup(C\cap D)$, and their closures meet only in
$C\cap D$. This contradicts the presence of points of $F_i$ in
$S(P,Q)$. Including the boundary of $U$ in the space being partitioned
is important in this argument.

Taking $U=X$ gives disjoint dense sets each keeping its share of
$L$ in one quasicomponent. A clopen partition of $X_i$ can still detach
a piece missing $L$, and a quasicomponent need not be connected.
The [paired Bernstein construction](../conjecture-5-impossibility-route.md#6-the-separator-transversal-route)
for connected sets would require control of those remaining cuts too.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
