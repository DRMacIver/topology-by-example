# A countable rank for the loss of connected witnesses

This informal argument iterates the [global diagonal](two-core-global.md)
on closed subsets. The boundary condition at each step is relative to
the current closed set. The connected witnesses are still sought in
the ambient space. This distinction gives a monotonicity property for
subspaces.

Let $X$ be a nontrivial Polish biconnected space without a dispersion
point, called a candidate. A large set contains a nondegenerate
connected subset without a dispersion point. If a closed subset of $X$
is large, it contains a closed candidate, by taking the closure of a
witness. We use the [finite removal theorem](../../../lean/TopologyByExample/Theorems/CompactBiconnectedObstructions.lean#L508)
for such witnesses.

## A derivative

For a closed set $K\subseteq X$, remove from $K$ every open $U$ of
$X$ such that
$$
K\cap\partial_X U\text{ is countable},\qquad
\overline U^{\,X}\text{ is not large}.
$$
From the closed remainder discard all its relatively open countable
subsets. They have countable union by second countability. Write
$D_X(K)$ for the resulting closed perfect set, possibly empty.

Start with $K_0=X$, set $K_{\alpha+1}=D_X(K_\alpha)$, and take the
perfect part of the intersection at each limit, again removing just
the relatively open countable subsets of that intersection. The first step gives the perfect part
of the [common closed set for countable cuts](two-core-kernel.md#a-common-closed-set-for-all-countable-cuts).
No exclusion of the other cases in that argument is needed here.

**The process reaches the empty set at a countable ordinal.**
Moreover one partition of $X$ into countably many disjoint sets
$X_i$, each meeting every uncountable closed set, works at every
stage. For each $\alpha$, all the points of $X_i\cap K_{\alpha+1}$
lie in a single quasicomponent of $X_i\cap K_\alpha$ when nonempty.

## Thickening the relative sides

Fix $K$ and put $L=D_X(K)$. Let $P,Q$ be disjoint relatively open
subsets of $K$ with countable relative boundaries, both meeting $L$.
Then
$$
\overline P^{\,K}\cap\overline Q^{\,K}\text{ is infinite}.
$$

Indeed choose a compatible metric and set
$$
U_P=\{x\in X: 3d(x,P)<d(x,K\setminus P)\}
$$
and similarly for $Q$. All sets used in the distances are nonempty.
The trace of $U_P$ on $K$ is $P$, and the trace of its closure is
$\overline P^{\,K}$. For the latter equality, a point of $K\setminus P$
in the closure has distance zero from $P$. Thus the boundary of $U_P$
meets $K$ exactly in the relative boundary of $P$.

The closures of $U_P,U_Q$ meet only on $K$. A common point satisfies
$3d(x,P)\le d(x,Q)$ and the reverse inequality with $P,Q$ exchanged,
forcing both distances to be zero. Hence their intersection is precisely
the displayed relative intersection. Both ambient closures contain
closed candidates by the definition of $L$. Their intersection cannot
be finite, since deleting it from one candidate would contradict
biconnectedness with the other. This proves the assertion.

The same proof works for any two disjoint relatively open sets with
countable boundaries that meet $L$, regardless of whether their union
is dense. Consequently the [diagonal with varying boundaries](two-core-global.md#the-diagonal-with-varying-boundaries)
works inside $K$. After the infinitude assertion its proof uses only
second countability, the fixed opens meeting $L$, and the countability
of the relative boundaries. It gives a countable list of infinite
countable sets inside $K$, one contained in each of the displayed
intersections.

## Termination and simultaneous colouring

The decreasing closed sets stabilize at a countable ordinal. Each
strict successor step loses a basic open set meeting the current
closed set and missing its successor, and these basic opens cannot
be reused. Include the stabilized stage itself and pool the countably
many lists just obtained.

Give each listed set infinitely many points of every natural-number
colour using fresh points at each step. Complete the colouring so each
colour class $X_i$ meets every uncountable closed set by the
[Bernstein argument](two-core-global.md#simultaneous-control-on-closed-regions).
All stages are perfect, so $X_i\cap K$ is dense in each stage $K$.
If a clopen partition of $X_i\cap K$ separated two points of
$X_i\cap D_X(K)$, the relative closures $C,E$ of the sides would
cover $K$. Their intersection is countable since it is closed and
misses $X_i$. The disjoint relative opens $K\setminus E,K\setminus C$
have boundaries in that intersection and each meets $D_X(K)$. Their
closures must therefore meet in a listed set, contradicting the
absence of colour $i$ from $C\cap E$.

If the stabilized set $K$ were nonempty, $D_X(K)=K$ would now make
each $X_i\cap K$ connected. These sets are dense in a nonempty
perfect space, hence nondegenerate. Two of them contradict
biconnectedness. This proves termination. Denote the first empty
stage by $\rho(X)$.

## Passing to subspaces

For any subcandidate $Y\subseteq X$, even if it is not closed, its
stages satisfy
$$
K_\alpha(Y)\subseteq Y\cap K_\alpha(X).
$$
At a successor, restrict any removing open set to $Y$. Its new
boundary is contained in the old one, relative to $Y$, and its
closure is contained in the old closure. Nonlargeness is hereditary.
Taking perfect parts preserves the inclusion because a countable
relatively open neighbourhood would restrict to such a neighbourhood
on the smaller set. This also handles the limit step.

More generally, if $Y\subseteq K_\gamma(X)$ the same induction gives
$K_\alpha(Y)\subseteq K_{\gamma+\alpha}(X)$. At a nonzero limit
$\lambda$, the indices $\gamma+\alpha$ for $\alpha<\lambda$ are
cofinal in $\gamma+\lambda$.

## A minimal rank and a single choice of core

Now suppose $X$ has two disjoint closed countable dispersion sets
$A,B$. Pass to a subcandidate of least rank and rename it $X$.
Both cores restrict to it and every further subcandidate has the
same rank $\rho$. Thus every nonempty stage meets every subcandidate
in an uncountable set, since it contains the corresponding nonempty
perfect stage of the subcandidate.

If $\alpha+1<\rho$ and $U$ is ambient open with boundary meeting
$K_\alpha$ countably, then
$$
\overline U^{\,X}\text{ is large}\quad\Longleftrightarrow\quad
U\cap K_{\alpha+1}\ne\varnothing.
$$
The reverse direction is the definition of the derivative. For the
forward direction, a closed candidate in the closure meets
$K_{\alpha+1}$ uncountably and the boundary cannot account for it.
In fact $U$ then meets **every** $K_\beta$ for
$\alpha+1\le\beta<\rho$ uncountably. By thickening, any relatively
open $P$ in $K_\alpha$ with countable relative boundary meeting
$K_{\alpha+1}$ likewise meets all those later stages uncountably.

Call a closed countable subset $S$ of $K_\alpha$ a cut at that stage
if its deletion from $K_\alpha$ has a clopen partition with both sides
meeting $K_{\alpha+1}$. Any two cuts, even at **different** stages,
intersect in a set containing one of the listed infinite sets. Indeed
restrict the earlier cut and its two open sides to the later stage.
Both sides still meet the next stage uncountably by the previous
paragraph. In the two-by-two array of intersections with the later
sides, each row and column has a cell meeting the next stage. Two
opposite cells therefore meet that stage. Their relative boundaries
are countable and the intersection of their closures lies in both
cuts, proving the assertion.

In particular there is **one** choice $D=A$ or $B$ such that at every
stage with nonempty successor, $K_{\alpha+1}\setminus D$ lies in
one quasicomponent of $K_\alpha\setminus D$. Otherwise the traces
of the disjoint cores would provide disjoint cuts, possibly at
different stages.

Finally, when $\gamma+\beta\ge\rho$ for some $\beta<\rho$, the
closed set $K_\gamma$ cannot be large. A closed candidate inside it
would have empty stage $\beta$ by the shifted inclusion, contrary to
minimality. One cannot simply cancel an initial ordinal segment here.
For example $1+\omega=\omega$, and $1+n<\omega$ for every finite $n$.

## Dispersion after a single common puncture

In the least rank candidate there is a set $F$ of at most one point
such that for every $\alpha<\rho$ and every countable relative
$G_\delta$ subset $H$ of $K_\alpha$, the set
$$
(K_\alpha\setminus H)\setminus F
$$
disperses $X\setminus F$. The choice $H=K_\alpha\cap(A\cup B)$
makes all these dispersion sets disjoint from both original cores.

Indeed the Polish spaces
$$
Z(\alpha,H)=(X\setminus K_\alpha)\cup H
$$
cannot be large. A witness would have a closure in $Z(\alpha,H)$
that is a subcandidate meeting $K_\alpha$ at most countably.
The family is directed by inclusion. To dominate two members, use
the later ordinal and take the union of the two exceptional sets
restricted to that stage. The union is again relatively $G_\delta$.

If there is any nondegenerate component in one of these spaces, it
has a dispersion point $p$. Any second nondegenerate component from
the family meets the first by biconnectedness, and the two lie in
one component of a common larger member. That component has a
dispersion point, which must belong to and disperse each of the
two smaller connected sets. By
[uniqueness](two-core-restoration.md#testing-one-core) it equals $p$.
Delete this common point if needed. All the $Z(\alpha,H)\setminus F$
are now totally disconnected, proving the claim.

In particular if $1<\rho$, the quasicomponent of $X\setminus D$
containing $K_1\setminus D$ contains a dispersion set for the
punctured space, disjoint from both cores. This assertion refers to
the quasicomponent before the possible puncture.

## Rank one and the cover alternatives

A candidate covered by two closed totally disconnected sets with
countable intersection has rank one. Outside their intersection
each point belongs to an open set with countable boundary and totally
disconnected closure, namely the complement of the other closed set.
The same argument applies to a simultaneous partition as in
[case 2 of the kernel argument](two-core-kernel.md), using the
individual open pieces. Conversely, if $\rho=1$, the common perfect
set there is empty. Its proof then gives either the two-set cover
with countable intersection or the simultaneous partition on a
subcandidate. Thus these alternatives taken together are equivalent
to least rank one.

## What the iteration does not give

The simultaneous colouring protects the next stage from clopen splits
in the preceding stage. The protected sets themselves decrease to the
empty set, so there is no surviving pair on which this argument proves
connectedness. The least rank could even be one. In that case every
point outside a countable closed remainder lies in a countable-boundary
open set with nonlarge closure. Indeed the remainder before taking the
first perfect part is countable. This argument does not rule out that
case or any higher least rank.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
