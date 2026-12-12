# Simultaneous clopen pieces or an unavoidable quasicomponent

This informal argument complements the [two-core descent](two-core-descent.md).
It distinguishes an ordinary clopen partition from a succession of
partitions of smaller closed sets. The latter can introduce new clopens
after a limit.

Let $X$ be a nontrivial Polish biconnected space without a dispersion
point, called a candidate. Let $A,B$ be disjoint closed countable
dispersion sets. A subcandidate means a subspace which is a candidate
in its own right, in particular Polish. Call a subset large if it contains
a nondegenerate connected subset without a dispersion point.

There are three possibilities, in the following order of tests.

1. A closed subcandidate after at most two punctures is covered by two
   closed totally disconnected sets meeting exactly in one inherited
   core, as in the descent.
2. There is a subcandidate $Y$ with a closed countable dispersion set
   $E$ for which $Y\setminus E$ has a countable partition into nonempty
   **simultaneously clopen** pieces $H_n$. For every finite $I$ the set
   $E\cup\bigcup_{n\in I}H_n$ is closed and totally disconnected in
   $Y$. Here $E$ can be larger than the inherited core. The two
   original disjoint dispersion sets also restrict to $Y$.
3. For one of $D=A,B$ there is a single quasicomponent $K$ of
   $T=X\setminus D$ meeting **every subcandidate** uncountably.
   In particular $K$ is totally disconnected. Two points of $K$
   lie on the same side of every clopen partition of $T$.

The second case gives more than the successive clopens of the descent.
Every subunion with $E$ restored is closed in $Y$, including arbitrary
infinite subunions. In the third case the assertion concerns the
original $X$, including subcandidates that are not closed in $X$.

## A common direction for the cuts

Exclude case 1. We use the finite union step of the descent for either
core $D$. In particular for any binary clopen partition of $X\setminus D$
at least one part becomes large on adjoining $D$. These enlarged sets
are closed. A closed large set contains a closed candidate by taking
the closure of a witness.

For some choice of $D$ there is always exactly one large side in a
binary partition. Indeed, if cuts at $A$ and at $B$ both gave two
large sides, intersect their enlarged sides to form a two-by-two
array. Each row contains a large cell by applying the finite union
step with $B$ inside that row. Formally one may adjoin all of $B$
to each closed cell, which preserves nonlargeness by the Baire
argument in the [descent](two-core-descent.md#a-split-with-two-large-children-forces-alignment-at-the-other-core).
But opposite cells are disjoint, and the same argument requires a
large cell in every column. This is impossible by biconnectedness.

Fix $D$ with this uniqueness property. The clopens $H$ of $T$ such
that $D\cup H$ is large form an ultrafilter $\mathcal U$ on its
clopen algebra. In fact the other clopens form an ideal. To take a
finite union, first disjointify and apply the finite union step after
adjoining $D$.

Set
$$
K=\bigcap_{H\in\mathcal U} H.
$$
If nonempty, this is the quasicomponent of any of its points, since
$\mathcal U$ decides each complementary pair. Its complement in $T$
is covered by clopens outside $\mathcal U$. Take a countable subcover
and disjointify in enumeration order to get pairwise disjoint clopens
$P_n$ of $T$ covering $T\setminus K$. Every finite union with $D$
adjoined is nonlarge.

## A countable trace suffices to remove the limit stage

Suppose some subcandidate $C$ meets $K$ at most countably, allowing
$K=\varnothing$. In $C$ put
$$
E_0=C\cap(D\cup K).
$$
This set is countable and closed since $K$ is relatively closed in $T$.
Off $E_0$ the pieces $C\cap P_n$ are simultaneously clopen. For every
finite $I$ the set
$$
F_I=E_0\cup\bigcup_{n\in I}(C\cap P_n)
$$
is closed in $C$ and nonlarge. Indeed it adds only countably many points
to $C\cap(D\cup\bigcup_{n\in I}P_n)$, a closed nonlarge subset of $C$.
A closed candidate inside $F_I$ would have at most countably many
points outside this latter closed set. Such a relatively open part
of a crowded Polish space is empty. This argument takes closures in
$C$ and does not require $C$ closed in $X$.

As in the [one puncture argument](two-core-descent.md#one-puncture-works-for-every-finite-union),
there is a set of at most one point whose removal makes all the
$F_I$ totally disconnected. Remove that set, obtaining $Y$ and the
residual $E$. Discard empty pieces. There must still be infinitely
many pieces since otherwise $Y$ itself would be totally disconnected.
This is case 2. If there is no such $C$, case 3 holds.

When $K$ is empty take $C=X$. In this special instance one gets a
free ultrafilter on the piece indices. A set $J$ belongs to it exactly
when $\bigcup_{n\in J}P_n$ belongs to $\mathcal U$, since every such
union is clopen in $T$. Equivalently the corresponding subunion with
the residual core restored is large. A finite puncture preserves
largeness by finite removal applied to a witness. This gives no
assertion that the whole of a positive subunion is connected.

## A common closed set for all countable cuts

For a stronger conclusion broaden the first outcome to allow a
subcandidate covered by two closed totally disconnected sets with
**any countable intersection**. The original two cores still restrict
to that subcandidate. Suppose this broader outcome and case 2 are
both absent.

There is then a closed perfect set $L\subseteq X$ meeting every
subcandidate uncountably, with the following properties.

* If a closed countable set $S$ separates two points of $L$ by a
  clopen partition of $X\setminus S$, the closures of both sides
  contain closed candidates. In particular $S$ disperses $X$.
* Any two such sets $S_1,S_2$ intersect infinitely, even when
  separating different pairs of points.
* Consequently at least one of $A,B$ leaves all surviving points
  of $L$ in a single quasicomponent. If no two closed candidates
  intersect countably, **every** countable deletion does so, without
  a closedness condition on the deletion.

Here we can use the finite union step for any two closed nonlarge
sets with countable intersection. If their union were large, take
a closed candidate in it and puncture at most twice, contradicting
the broader exclusion. This also works for finitely many closed
nonlarge sets with pairwise countable intersections.

Let $L_0$ be the complement of the union of all open sets having
countable boundary and nonlarge closure. Choose a countable family
$O_n$ covering this union from among those open sets. Put
$$
V_n=O_n\setminus\bigcup_{j<n}\overline{O_j},
\qquad E_*=X\setminus\bigcup_n V_n .
$$
The $V_n$ are disjoint open sets with countable boundaries since only
finitely many earlier sets are used at each step. Their closures are
nonlarge and have pairwise countable intersections. Also $E_*$ is
closed and $E_*\setminus L_0$ is contained in the countable union of
the boundaries of the $O_j$. Indeed any point first covered at step
$n$ but lost from $V_n$ lies on an earlier boundary.

If a subcandidate $C$ met $L_0$ countably, $E_*\cap C$ would be
closed countable in $C$. Each finite union of the $V_n\cap C$ with
$E_*\cap C$ restored would be closed in $C$ and nonlarge by the
finite union step and the countable addition argument. The same
one-puncture proof would give case 2. Thus every subcandidate meets
$L_0$ uncountably. Remove from $L_0$ all relatively open countable
subsets. Their union is countable by second countability, and the
remaining closed set $L$ has no isolated point.

In fact for any open $U$ with countable boundary,
$$
\overline U\text{ is large}\quad\Longleftrightarrow\quad U\cap L\ne\varnothing.
$$
One direction is the definition of $L_0$. For the other, a closed
candidate in $\overline U$ meets $L$ uncountably and the boundary
cannot contain that intersection. Moreover the construction is
monotone on closed candidates. An open set with countable boundary
and nonlarge closure restricts to one with the same properties in a
closed candidate $C$. Thus $L_0(C)\subseteq L_0(X)$, and the perfect
part $L(C)$ lies in $L(X)$ as every neighbourhood of one of its
points meets $L_0(C)$ uncountably.

For a closed countable deletion splitting $L$, both open sides
have large closure by the equivalence. Any nonempty connected subset
missing the separator stays on one side and misses the opposite
closed candidate, so it is a singleton.
For two such cuts splitting $L$, intersect the two closed sides of
one with the two of the other. Every row and column has a large cell
by the finite union step. Thus there are two opposite large cells.
Their intersection is contained in $S_1\cap S_2$. It cannot be finite
since one could delete that intersection from a closed candidate in
one cell and contradict biconnectedness with a candidate in the other.

This proves the first three assertions for closed deletions. If no
two closed candidates intersect countably, a single such cut is
already impossible. For a separation after an arbitrary countable
deletion, take the common part of the two ambient side closures.
It is closed countable and the closures cover $X$ by density. Its
complement has a clopen partition separating the original sides.
This proves the last assertion.

## Splitting all the cuts through the perfect set on a countable domain

Still under the broader exclusions, fix any countable $F\subseteq X$.
It can be coloured with countably many colours so that **every closed
separator in $F$ splitting $L$ contains infinitely many points of
every colour**. If $F$ is finite the requirement is vacuous.

Write $T'=X\setminus F$. Consider disjoint clopens $P,Q$ of $T'$
each meeting $L\setminus F$. Their closures meet in an infinite subset
of $F$. Indeed $X\setminus\overline{T'\setminus P}$ is open with
trace $P$, closure $\overline P$ by density, and boundary contained in
$F$. Hence $\overline P$ contains a closed candidate by the definition
of $L_0$. The same holds for $Q$. Finite removal and biconnectedness
now give the infinitude.

Apply the [clopen pair diagonal](two-core-local.md#finite-intersection-first)
to just these pairs. In the code of each pair fix selected basic opens
on each side meeting $L\setminus F$. These anchors ensure that the
intersections formed along a convergent sequence of codes still meet
$L\setminus F$ on both sides. Thus every code belongs to a basic
neighbourhood on which the common intersection of all the closure
intersections is infinite. There are only countably many such basic
neighbourhoods. Give each of these infinite sets infinitely many points
of every colour by a countable schedule choosing fresh points.

If a closed $S\subseteq F$ splits $L$, both relatively open sides in
$X\setminus S$ meet $L\setminus F$ since $L$ is perfect Polish.
Their traces on $T'$ are an eligible pair and the closure intersection
is contained in $S$. This proves the colouring assertion.

Thus after deleting any subset of $F$ that misses a whole colour,
the surviving points of $L$ belong to one quasicomponent. Otherwise
the intersection of the ambient closures of the two separating
sides gives a closed separator contained in the
deletion and splitting $L$. This concerns only cuts through $L$.
Cuts detaching open sets away from $L$ are uncontrolled.

The set $L$ need not be a connected witness by this argument.
In particular a quasicomponent in a totally disconnected space can
contain many points. Neither the simultaneous partition nor the
unavoidable quasicomponent has been excluded here.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
