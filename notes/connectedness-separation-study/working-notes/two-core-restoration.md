# Disjoint separators or an ultrafilter on a specified dispersion set

This is an informal reduction of the [two-core question](research-account.md#what-remains-plausible-and-what-would-count-as-progress).
It does not settle existence. It has not been formalized in Lean.
The subsequent [diagonal argument](two-core-diagonal.md) excludes
alternative 2 below.

Call a nontrivial Polish biconnected space without a dispersion point a
candidate. A core here means a closed countable set with totally disconnected
complement. A separator is a closed set with disconnected complement.
Suppose a candidate $X$ has disjoint cores $A,B$.

**Reduction.** Some co-countable subspace $Z$ of $X$ is a candidate with
the two inherited cores and satisfies one of the following.

1. Each inherited core contains countably infinitely many pairwise
   disjoint separators of $Z$.
2. On one inherited core $D$ there is a free ultrafilter $\mathcal U$
   such that for every $C\subseteq D$ the space
   $(Z\setminus D)\cup C$ is connected without a dispersion point for
   $C\in\mathcal U$, and totally disconnected otherwise.
   Every separator contained in the other core contains countably
   infinitely many pairwise disjoint separators of $Z$.

The difference from [the earlier ultrafilter alternative](../conjecture-5-impossibility-route.md#17-two-disjoint-countable-cores-or-a-free-ultrafilter)
is that we start *with* two disjoint closed cores. We test each specified
core separately and obtain connectedness of the whole positive restoration.
No P-point hypothesis is used.

## Two facts about separators

A candidate is crowded and Baire. Every co-countable subspace is dense
and Polish. When it is connected it inherits biconnectedness, and when
all its finite punctures are connected it cannot have a dispersion point.
Conversely, [finite removal](../../../lean/TopologyByExample/Theorems/CompactBiconnectedObstructions.lean#L508)
preserves connectedness in a candidate.

First, a countable separator remains a separator after intersecting it
with a co-countable subspace. Both open sides survive by density. This
also preserves any disjoint family of countable separators.

Second, suppose a core $D$ contains no two disjoint separators.
For any separator $S\subseteq D$ write $X\setminus S=U\sqcup V$
as two nonempty open sides. Each side has connected closure. Indeed, if
$\overline U$ split into two clopen parts, intersecting each part with $U$
would give two nonempty open sets with disjoint closures. Each boundary
lies in $S$ and separates its open set from $V$. The same argument works
for $V$. Both closures are nondegenerate. A connected subset avoiding $S$
is confined to one side and misses the opposite closure, so biconnectedness
forces it to be a singleton. Thus **every separator inside $D$ disperses $X$**.
This fact only needs the condition on separators in $D$, not closedness
of $D$ itself.

## Testing one core

Fix $D=A$ or $B$. Put $T=X\setminus D$ and $Y_C=T\cup C$ for
$C\subseteq D$. Call $C$ positive when every finite puncture of $Y_C$,
including the empty puncture, is connected. Positivity is upward closed
by density, unchanged by finite modifications, true of $D$ and false of
finite sets.

We may immediately take a finite puncture as our next candidate if its
residual $D$ contains two disjoint separators. Otherwise the second fact
above applies in *every* finite puncture of $X$.

If $C$ is not positive, choose a finite $F\subseteq Y_C$ and a separation
of $Y_C\setminus F$. In $X\setminus F$ the closures of the two sides cover
the space by density. Their intersection is a separator contained in
$D\setminus C$, since each side misses the closure of the other.
Hence $Y_C\setminus F$ is totally disconnected by the second fact.
Also $C$ and $D\setminus C$ cannot both fail positivity. Removing the
union of the two finite witnesses would leave two disjoint separators,
by the first fact.

Here is the intersection step. Suppose $C,E$ are positive but $C\cap E$
is not. Take a finite $F\subseteq Y_{C\cap E}$ and a nontrivial clopen
partition $H,K$ of $Y_{C\cap E}\setminus F$. In the two candidates
$Y_C\setminus F$ and $Y_E\setminus F$ respectively, form the closures
$$
P=\overline H^{\,Y_C\setminus F}\subseteq H\cup(C\setminus E),
\qquad
Q=\overline K^{\,Y_E\setminus F}\subseteq K\cup(E\setminus C).
$$
These are disjoint and nondegenerate. Hence they cannot both be connected.
If $P$ is disconnected, put $R=\overline K^{\,Y_C\setminus F}$.
Then $P\cap R$ is a separator of $Y_C\setminus F$ contained in
$C\setminus E$. In fact $P,R$ cover that candidate by density, and
the two open sides are $P\setminus R$ and $R\setminus P$. The first
contains $H$, so its closure is precisely $P$.
The second fact forces two disjoint separators inside the inherited core.
If $Q$ is disconnected, use $Y_E\setminus F$ instead. In particular this
argument works even if the two positive sets have a large common part.

In the remaining case positive sets are closed under intersection and
at least one of each complementary pair is positive. They form a free
ultrafilter. For a nonpositive $C$ every nondegenerate connected subset
of $Y_C$ has a dispersion point, since a finite deletion makes it totally
disconnected and the finite removal theorem would otherwise be violated.
Any two such subsets, even from different nonpositive restorations, meet
by biconnectedness. Their union is connected and lies in a nonpositive
restoration by the ultrafilter law, so also has a dispersion point. This
point belongs to both subsets and disperses both. Dispersion points are
unique here. Indeed if $p$ disperses a nondegenerate connected space,
a clopen split of its puncture gives two nondegenerate connected sets by
adding $p$ to each side. A separation of either enlarged side would give
a nonempty clopen part missing $p$ in the original space. Any dispersion
point must belong to both enlarged sides.

Consequently a single point, if needed, can be removed to make *all*
nonpositive restorations totally disconnected. Positive restorations
remain candidates. If the removed point belongs to $D$, restrict the
ultrafilter to the remaining cofinite subset. This establishes the exact
rule in alternative 2.

## Finishing the reduction

In the ultrafilter case every nondegenerate connected set has a trace
on the distinguished core belonging to the ultrafilter. Given a separator
inside the other core, its two side closures have disjoint traces on the
distinguished core. At least one closure is therefore totally disconnected.
[Splitting inside that closure](two-core-separators.md#splitting-inside-the-closure)
gives the stated infinitely many disjoint separators.

Otherwise the first test supplies a co-countable candidate with two
disjoint separators inside the first core. Test the second inherited core
there. The first pair survives every subsequent co-countable restriction.
If the second test also supplies a pair, apply the
[separator splitting argument](two-core-separators.md) to each pair.
This proves the reduction.

## Starting with a dispersion set that is not closed

The one-set test also works for an arbitrary countable dispersion set $D$.
The use of $P\cap R$ above is important here. The whole difference
$C\setminus E$ need not be relatively closed. All other separators in
the test are also obtained as closed intersections or boundaries, and
the sets $Y_C$ are still co-countable.

In the exact ultrafilter case one can then pass to a closed core.
Take a nontrivial clopen partition of the dense totally disconnected
complement of the residual $D$. The two ambient closures intersect in
a closed separator $S\subseteq D$. Its complement is disconnected, so
$D\setminus S$ is small by the exact rule. Thus $S$ is large, and
restoring $C\subseteq S$ over the complement of $S$ amounts to restoring
$C\cup(D\setminus S)$ over the complement of $D$. This preserves the
exact rule for the restricted ultrafilter. In particular $S$ disperses
the residual space. No closedness of the original dispersion set follows.

## Why colouring the cores separately falls short

Suppose initially neither core contains two disjoint separators.
For each separator $S\subseteq A$ and each nonempty clopen $K$ of
$X\setminus B$, the trace $S\cap K$ is noncompact. Indeed the closure of
every nonempty clopen of $X\setminus B$ is nondegenerate and connected
by the second fact (or connectedness of $X$ for the whole complement).
It meets $S$ since $S$ disperses $X$, and that meeting lies outside $B$.
Thus $S\cap K$ meets every nonempty clopen of $K$. The
[compact countable transversal theorem](../../../lean/TopologyByExample/Wip/Conj5CompactCountableTransversal.lean)
rules out compactness, since $K$ is uncountable.

Taking countably many disjoint nonempty clopens of $X\setminus B$ by
successive splitting and assigning a distinct colour to the $A$-points
in each gives every separator inside $A$ all colours. Leftover points can
be coloured arbitrarily. The symmetric construction works on $B$.

Yet the two binary colourings from clopen partitions $U_0,U_1$ of
$X\setminus A$ and $V_0,V_1$ of $X\setminus B$ fail together. Colour $A$
by the $V$ index and $B$ by the $U$ index. Each diagonal cell
$U_i\cap V_i$ is nonempty by the
[side closure argument](two-core-separators.md#the-case-where-both-original-sets-resist-splitting).
Its boundary is a separator contained in
$(A\cap V_i)\cup(B\cap U_i)$, entirely of colour $i$. Thus even these
colourings that split every single-core separator leave monochromatic
mixed separators of both colours.

The first alternative remains. It provides disjoint separators. The
problem of constructing disjoint nondegenerate connected subsets from
them remains unresolved.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
