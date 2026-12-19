# Scott spaces for the ranked triples

These arguments are informal. All orders below carry their
[Scott topology](../../content/properties/scott.md). This recovers the
given order as the specialisation order since principal lower sets
are Scott closed. See also the [compact families in Cantor space](other-witnesses.md)
and the [rigid examples](rigid.md).

## Ranks 112 and 593

Both triples are impossible. For any point $x$ of a subparacompact
space, every open cover has a member containing the whole lower set
$\downarrow x$. Indeed, choose a stage whose refinement covers $x$
exactly once. Every member meeting $\downarrow x$ must contain $x$,
so that unique member contains $\downarrow x$.

Apply this to the family of all open sets missing at least one point
of $\downarrow x$. It cannot cover the space. A point outside its union
is below every member of $\downarrow x$, and in particular is itself
below $x$. Thus $\downarrow x$ has a least element. Least elements need only be unique up to equivalence in the preorder.
Comparable points have the same principal upper set of a least element.

For Scott spaces this partitions the space into clopen compact sets.
For each least element $m$ the fibre is precisely $\uparrow m$. If a
directed set has a supremum in this fibre, each of its members has
the same least element below it, so the fibre is Scott open. The
other fibres form its open complement. Every cover member containing
$m$ contains the whole fibre. Thus the partition refines every open
cover, proving ultraparacompactness, and gives closed compact
neighbourhoods, proving local relative compactness.

## Ranks 214 and 622

Let $Y$ be compact Hausdorff and order its nonempty compact subsets by
reverse inclusion. The Scott topology has as a base
$$
\Box U=\{K:K\subseteq U\},\qquad U\text{ open in }Y.
$$
Indeed a directed family has supremum its intersection. If the
intersection lies in $U$, some member lies in $U$ by compactness.
Conversely the closed neighbourhoods of $K$ form a directed family
with intersection $K$. Thus any Scott open containing $K$ contains
one such neighbourhood and therefore all nonempty compact subsets
of its interior.

The closure of $\Box U$ consists of the compacts meeting $\overline U$.
A compact missing $\overline U$ is separated by $\Box(Y\setminus\overline U)$.
Otherwise each basic neighbourhood contains a singleton from $U$.
The interior of this closure is $\Box\operatorname{int}\overline U$,
again by testing singletons. Normality of $Y$ gives regular open sets
between any compact and its prescribed open neighbourhood. This proves
semiregularity.

For 214 take $Y=[0,1]$. The sets $[0,t]$ form an uncountable chain.
A zero-dimensional subspace meets it at most once, since clopen sets
cannot distinguish comparable points and the space is $T_0$.

For 622 take the one-point compactification of an uncountable discrete
space. The singleton subspace is a copy of $Y$, so first countability
fails at the singleton consisting of the point at infinity.

## Ranks 276, 398, 547 and 700

Use more than $\mathfrak c$ disjoint ordered copies of $[0,1)$ with
a common top $p$ adjoined, and no other comparabilities. A nonempty
open contains $p$ and an open final interval on each arm, possibly
the whole arm. This follows by considering directed subsets in a
single arm. Moving linearly within one arm or via $p$ between arms
gives injective paths within every nonempty open. These maps are
continuous because the usual interval topology on a closed arm
including $p$ refines the induced topology.

The set of minima is closed discrete. Its individual points are closed,
but no two have disjoint neighbourhoods. This gives the failures of
limit point compactness, collectionwise Hausdorffness and pseudonormality.

At $p$, a set missing $p$ has $p$ in its closure only if it is
cofinal along some arm, so there is a sequence converging to $p$.
At a point $x$ below $p$ the same sequence also works. Otherwise,
if $p$ is outside the closure, only the arm through $x$ matters.
A point above or equal to $x$ gives a constant sequence, and in its
absence we can approach $x$ from below. Thus the space is Fréchet–Urysohn.

Suppose $V_n(x)$ were a weak base. At each $x$ some $V_n(x)$ meets
only finitely many arms away from $p$. Otherwise pick points from
$V_n(x)$ on distinct arms avoiding the arm of $x$. Removing their
initial segments up to and including the chosen points leaves an
open neighbourhood of $x$ containing no $V_n(x)$. Choose one such
finite-arm set for each $x$. Starting with $\{p\}$, at each step
adjoin the chosen sets of all current points. The countable union
passes the weak base test, yet has size at most $\mathfrak c$ and
so cannot be open.

## Rank 804

Order the finite subsets of $\omega_1$ by inclusion. Add a maximal
point $t$ above all of them, and for each countably infinite
$S\subseteq\omega_1$ a maximal point $c_S$ above exactly the finite
subsets of $S$. A directed family of finite sets whose union is
countably infinite has no supremum, since it has the incomparable
upper bounds $t$ and $c_S$ with $S$ its union. An uncountable union
gives supremum $t$. All other existing directed suprema are attained.

The finite sets form a sequentially closed subset. Each sequence of
them has countable union $A$, and the complement of the finite subsets
of $A$ is Scott open and contains every maximal point. Yet $t$ belongs
to the closure of the finite sets. Each level of a fixed finite size
is discrete as a subspace, since a single member can be joined with
all larger sizes and all maximal points to give an open set. Each
$c_S$ is isolated. Together with $\{t\}$ these give the required
countable union of zero-dimensional subspaces.

## Rank 842

Take two incomparable copies of $\omega_1$ with a common top $t$.
For each nonzero countable limit ordinal $\lambda$ in each arm add
a maximal point above exactly the ordinals strictly below $\lambda$
on that arm. These maximal points are incomparable to $t$. A bounded
increasing family without a largest ordinal has no supremum, since
the added point and the limit ordinal are incomparable upper bounds
and neither has a smaller upper bound. The only unattained directed
suprema are $t$ from cofinal subsets of either arm. Thus Scott openness
requires upward closure and, for sets containing $t$, tails of both
arms. Countable intersections preserve these conditions. No principal
upper set containing $t$ contains tails of both arms.

## Rank 912

Order the countable subsets of an uncountable set $E$ by reverse
inclusion, including the empty set. At $A$ a base is given by the
conditions of avoiding a finite subset of $E\setminus A$. These tests
are Scott open by directedness. If no such test suffices for an open
neighbourhood $U$, choose $B_n$ outside $U$ avoiding the first $n$
terms of fixed enumerations of all earlier $B_i\setminus A$, using
all terms of shorter lists. Then
$$
A\cup\bigcup_{i\ge n}B_i
$$
decreases to $A$. These countable sets have supremum $A$ but none
belongs to $U$, since each contains $B_n$. This proves the base claim.

The same avoidance rule applied to previous replies wins the $W$-game
at $A$. At the empty set, each neighbourhood can exclude only finitely
many singletons. A nested family of finite sets contains at most one
distinct set of each size. Thus a nested neighbourhood base could
exclude at most countably many singletons, a contradiction.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
