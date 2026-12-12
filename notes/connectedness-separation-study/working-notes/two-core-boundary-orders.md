# Common boundaries and finite unions of totally disconnected sets

This informal argument continues the [individual trace theorem](two-core-both-orders.md).
It applies to actual separators, including common boundaries. The
dichotomy below has not been formalized in Lean.

Let $X$ be a nontrivial Polish biconnected space without a dispersion
point, with disjoint closed countable dispersion sets $A,B$. Choose
which one to call $A$. After at most one puncture in each core one
of the following holds, using the residual notation.

1. There is a topological embedding of $A$ in Cantor space under
   which **every closed separator contained in $A$ has uncountable
   image closure**.
2. There are nonempty open sets $U_\alpha$ for $\alpha<\omega_1$,
   with boundaries in $A$. Write $F_\alpha=\overline{U_\alpha}$
   and $P_\alpha=B\cap U_\alpha=B\cap F_\alpha$. For every finite
   set $I$ of indices, putting $G=\bigcup_{i\in I} F_i$, we have
   * $G$ is totally disconnected,
   * $B\setminus G$ is a closed dispersion set, and every
     nondegenerate connected subset meets it infinitely,
   * for every $\alpha$ later than all of $I$, every nondegenerate
     connected $C$ meeting $U_\alpha$ meets
     $P_\alpha\setminus\bigcup_{i\in I}P_i$ infinitely.

In particular the $P_\alpha$ are clopen in the countable space $B$
and none is contained modulo finite sets in any finite union of its
predecessors. There is a stronger restriction on the boundaries in
the proof. After choosing countably many earlier patches we can
require the next boundary to have countable image closure under
**any prescribed countable family** of continuous Cantor labellings
of $A$.

## Testing small boundaries against a totally disconnected space

Let $Z$ be a totally disconnected subspace containing $A$. There
is a continuous labelling of $A$ in Cantor space such that if
$S\subseteq A$ has countable image closure, no nonempty
$L\subseteq Z$ in which every nonempty clopen is
uncountable can have $S$ meeting all its nonempty clopens.

Use the [binary splitting tree](two-core-orders.md#ordering-a-closed-countable-set)
on $Z$ retaining nodes meeting $A$, with continuous bits on $A$
distinguishing the children. If $S$ meets every nonempty clopen
of $L$, follow the tree with the whole of $L$ until a split divides
it. This happens since a point in $S\cap L$ reaches a singleton
and until a split the entire set survives even at limits. Repeat
on both resulting clopens. Each infinite binary path gives nested
nonempty compact closures of the labels of the $S$-traces. Distinct
paths give disjoint intersections, proving the assertion.

In particular, let $C$ be any nondegenerate connected subset of
$X$ and $V$ a nonempty proper open subset of $C$ with boundary
contained in $S$. Then
$$
\overline V^{\,C}\not\subseteq Z.
$$
Every nonempty clopen of this closure meets $V$ and hence is
uncountable by the distance argument in $C$. If it missed $S$
it would be open and closed in $C$, which is impossible.

## Obtaining a side with totally disconnected closure

First normalize $B$ by [finite trace removal](../conjecture-5-impossibility-route.md#3-removing-finite-traces-on-a-dispersion-set).
We explain how to arrange that every separator $S\subseteq A$
passing a fixed countable-closure test supplies a nonempty proper
open set $U$ with totally disconnected closure and boundary in $S$.

If $S$ does not disperse, take a separation of its complement.
A nondegenerate connected subset lies on one side and misses the
closure of the other. That other closure is totally disconnected by
biconnectedness. If $S$ disperses, apply [local refinement](two-core-local.md)
to $X\setminus S$. Either we get disjoint closures and again one
is totally disconnected, or, assuming there is no suitable $U$,
some $p\in S$ has the property that
every nonempty clopen of $X\setminus S$ accumulates at $p$. For
the latter assertion, the exceptional clopen in local refinement
has this property for all its nonempty subclopens. Any clopen
disjoint from it and not accumulating at $p$ would have closure
disjoint from the exceptional clopen with $p$ restored. That restored
set is connected, so the disjoint closure would
itself supply the desired totally disconnected closure.

If all separators already supply a suitable $U$, no preliminary
test or puncture in $A$ is needed. Otherwise fix one exceptional
separator $S_0$ and its point $p$. Write $X_0$ for the space before
deleting $p$ and now take $X=X_0\setminus\{p\}$ with residual
$A$. This preserves the candidate by
[finite removal](../../../lean/TopologyByExample/Theorems/CompactBiconnectedObstructions.lean#L508).
Let $T=X_0\setminus S_0$. Every nonempty clopen $R$ of $T$ gives
a connected $R\cup\{p\}$, since a clopen side missing $p$ would
contradict the accumulation property.

Partition $T$ into two nonempty clopens. Their closures in $X$
are totally disconnected, since each misses the other clopen with
$p$ restored in $X_0$. For the preliminary test use both trees on
these closures, retaining nodes meeting $A$. This works even though
each closure need contain only part of $A$. The children are closed
in $X$, so their disjoint traces can be separated by a continuous
bit on all of $A$ by a distance ratio with threshold omitted on $A$.

Now suppose $S\subseteq A$ passes both tests and separates $X$.
Each open side of the separation contains a nonempty clopen of $T$.
Indeed intersect the side with one of the two original clopens
where it meets it, possible by density. Take the closure of this
intersection in $T$. Its nonempty clopens are uncountable by density
of the intersection in its closure and openness in $X$. The tree
test on the corresponding original closure gives a nonempty clopen
of this relative closure missing $S$. It lies in the side since the
relative boundary is contained in $S$, and is open and closed in
$T$. Consequently either side has totally disconnected closure in
$X$, by using a clopen in the opposite side with $p$ restored.
This completes the preliminary step.

## Recursion

Assume the first alternative fails on the resulting space. We
can then find a closed separator inside $A$ with countable image
closure simultaneously for any countable list of continuous
labellings. Combine their bits with the indicators of a countable
clopen base of $A$ as a single embedding. Countability of the
closure for this embedding implies it for every listed projection
by compactness.

At stage $\alpha$ include the preliminary tests and any desired
extra labellings. For each finite union $G$ of earlier closures,
including the empty union, and each finite $J\subset B$, also
include the test for
$$
Z(G,J)=X\setminus\big((B\setminus G)\setminus J\big).
$$
This contains $A$ and is totally disconnected by the inductive
infinite-intersection assertion, initially by normalization of $B$.
There are only countably many tests. Take a separator passing all
of them, and obtain $U_\alpha,F_\alpha$ by the preliminary step.

If a nondegenerate connected $C$ meets $U_\alpha$, it cannot lie
in $F_\alpha$. Apply the boundary test to $V=C\cap U_\alpha$.
Its relative closure must meet $(B\setminus G)\setminus J$ for
each finite $J$. All these meetings are in $P_\alpha$, since the
boundary misses $B$. This proves the last assertion.

For the induction, consider instead $V=C\setminus F_\alpha$,
which is nonempty. If it is all of $C$, the previous assertion
about $B\setminus G$ suffices. Otherwise its boundary also lies
in the selected separator. The same test forces infinitely many
meetings with $B\setminus G$ in its relative closure. None is on
the boundary of $F_\alpha$, so they are outside $G\cup F_\alpha$.
This proves the induction and implies total disconnectedness of
the enlarged union. The residual dispersion set is closed since
each $P_i$ is clopen in the closed set $B$.

One may include at each stage the earlier combined embeddings as
extra tests. Thus even if the first alternative fails, the thin
separators selected in the recursion are constrained by all the
earlier tests. This argument does not prove that the transfinite
family is impossible, or that separators in the first alternative
admit a simultaneous splitting into two colours.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
