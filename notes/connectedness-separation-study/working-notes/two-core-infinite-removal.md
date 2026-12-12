# Infinite deletions preserving connectedness

This is an informal strengthening of the [cofinite trace obstruction](two-core-cofinite.md).
[InfiniteRemoval](../../../lean/TopologyByExample/Theorems/InfiniteRemoval.lean)
verifies the conclusion by a [shorter argument](two-core-consolidation.md).
The original proof below uses only clopen
sets and second countability. In particular it bypasses the
total disconnectedness test used there.

**Theorem.** Let $X$ be a nontrivial separable metric space connected
after every finite deletion, including the empty deletion. Every
infinite $A\subseteq X$ has a countably infinite subset $B$ such
that $X\setminus B$ is connected. In a Polish biconnected space
as above, $B$ can be chosen so that $X\setminus B$ is itself
a candidate, hence stays connected after **every further finite
deletion**.

Restoring any subset of the deleted points preserves connectedness
since every countable deletion is dense. Indeed every nonempty open
set is uncountable by the distance function and connectedness.
We can take $A$ countably infinite at the outset.

## A thinning with finite initial segments

Suppose every infinite subset of $A$ disconnects $X$ on deletion.
For a finite union $W$ of members of a fixed countable base,
say that $E\subseteq A$ allows $W$ if there exists a nonempty
clopen of $X\setminus E$ disjoint from $W$. This property is
upward closed in $E$, by density and restriction.

Enumerate the possible $W$ as $W_i'$. Start with $M_0=A$.
At step $i$ let $F_i$ be the finite set of points chosen at
earlier steps. If some infinite $N\subseteq M_i$ has
$F_i\cup N$ not allowing $W_i'$, use such an $N$. Otherwise
take $N=M_i$. Choose $b_i\in N$ and set
$M_{i+1}=N\setminus\{b_i\}$. Put $B=\{b_i:i\ge0\}$.

If $B$ allows $W=W_i'$, then **$F_i\cup E$ allows $W$ for
every infinite $E\subseteq B\setminus F_i$**. Indeed the
negative choice would preclude allowance for $B$ by upward
closure. We retain the finite initial segment in this conclusion.

## Covering almost every deleted point

Write $T=X\setminus B$. Fix a nonempty $W=W_i'$ allowed by
$B$. Call $b\in B$ covered if some clopen of $T$ disjoint from
$W$ has ambient closure containing a neighbourhood of $b$.

**Only finitely many points of $B$ are uncovered.** Otherwise
choose an infinite set $D$ of uncovered points outside $F_i$.
Take an uncountable almost disjoint family of infinite subsets
$E$ of $D$, by coding finite binary strings with points of $D$
and taking the sets of prefixes of infinite strings.

For each $E$ choose a nonempty clopen $H_E$ in
$X\setminus(F_i\cup E)$ disjoint from $W$, using the thinning.
It misses $D$ entirely. Indeed if it contained $b\in D$, its
restriction to $T$ would cover $b$ by relative openness and
density. For distinct $E,G$ the intersection $H_E\cap H_G$
is therefore clopen in
$$
X\setminus\bigl(F_i\cup(E\cap G)\bigr).
$$
For openness write the
two clopens as traces of ambient opens. At a point of their
intersection the intersection of those opens might include extra
points of $E\triangle G$. Each such point belongs to the domain
of one of the clopens and would belong to it, contradicting
avoidance of $D$. For closedness, any limit point in the displayed
space belongs to at least one of the domains, hence to its clopen.
Thus it lies outside $D$ and belongs to both clopens.

This intersection misses $W$ and the deleted set is finite,
so connectedness makes it empty. Restriction to $T$ now gives
uncountably many pairwise disjoint nonempty open sets in a
second-countable space, a contradiction.

## From local covers to a finite separator

There are uncountably many distinct clopen partitions of $T$.
For each infinite $E\subseteq B$ restrict a nontrivial clopen
partition of $X\setminus E$ to $T$. The two ambient closures
meet in an infinite subset of $E$, since they cover $X$ and a
finite intersection would separate a finite puncture. Thus
an uncountable almost disjoint family as above supplies distinct
partitions.

Code these ordered partitions by listing on each side all basic
opens whose traces on $T$ lie on that side, in binary coordinates.
Take a nonisolated code, possible by second countability. Call its
sides $P,R$. List the basic opens selected on either side and let
$W_n$ be increasing finite initial unions of them covering $T$
in the limit, starting with $W_0$ meeting both sides. For each
$n$, $B$ allows $W_n$, since a different partition agreeing on
the finitely many selections gives a nonempty clopen of $T$
by symmetric difference, missing $W_n$.

For all but finitely many $b_j$ choose a clopen $H_j$ of $T$
missing $W_{n(j)}$ whose closure contains a neighbourhood of $b_j$,
with $n(j)$ tending to infinity. Indeed use the greatest eligible
$n\le j$, skipping if none exists. The preceding section gives
cofinitely many successes for every fixed $n$. Write $F$ for
the finite set of skipped points.

Now $P\setminus\bigcup_j H_j$ is clopen in $T$, since the family
is locally finite there by the increasing open cover $W_n$. It
still meets $W_0$ and misses $R$. Its ambient closure misses
$B\setminus F$, since on $T$ the closure of $H_j$ has trace
exactly $H_j$. Thus this same set is clopen in $X\setminus F$,
contradicting finite removal. This proves the first assertion.

## Retaining a candidate

Suppose $X$ is also Polish and biconnected. Take an infinite
countable $B_0\subseteq A$ leaving a connected complement $Y$.
If $Y$ has no dispersion point we are done. Otherwise let $p$
be its [unique dispersion point](two-core-restoration.md#testing-one-core).
Apply the first assertion in $X\setminus\{p\}$ to $B_0$. For
the resulting infinite $B\subseteq B_0$, the space $X\setminus B$
contains the dense connected $Y$, so is connected. Any dispersion
point would disperse $Y$, hence equal $p$. But the further puncture
at $p$ is connected and nondegenerate by construction. This proves
the assertion, using Polishness of countable deletions and
[finite removal](../../../lean/TopologyByExample/Theorems/CompactBiconnectedObstructions.lean#L508).
The same argument by density applies on restoring any subset of $B$
after any prescribed finite deletion.

In particular the countable separators of a candidate cannot
include a subset of every infinite subset of any one countable
set, even allowing finitely many extra points per separator.
This says nothing yet about partitioning an entire dispersion
set into two sets each permitting connected deletion. That
distinction leaves the two-core problem open here.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
