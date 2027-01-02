---
name: Infinite sets meeting every star and branch finitely
order: 1
status: lean
lean: TopologyByExample.Alpha.TransversalStars.escape
---
## Statement

Suppose that no finite union of stars and branches covers
$A\setminus\{\varnothing\}$, where $A\subseteq T$. Then $A$ contains
an infinite set of nonempty words meeting every star and every branch
in a finite set.

## Proof

Extend the [filter](../../../glossary/filter-and-ultrafilter.md) generated
by $A$, the complement of the root and the complements of all stars and
branches to an ultrafilter $\mathcal U$. The hypothesis ensures that
every finite intersection of these generating sets is nonempty.

For $v\in T$ let $C_v$ be the *cone* of words extending $v$. Put
$$
L=\{v\in T:C_v\in\mathcal U\}.
$$
This set contains the root. Any two of its words are comparable since
their cones intersect. Hence $L$ lies in a branch with its root.
Indeed, if the lengths are bounded, extend a longest word arbitrarily.
Otherwise the words determine a unique infinite sequence.
In particular $T\setminus L\in\mathcal U$.

[List the words](../countably-infinite.md) as $v_0,v_1,\dots$.
For each $n$ choose $w_n\in A\setminus L$ outside the stars $S_{v_i}$
for $i\le n$ and outside the cones $C_{v_i}$ for $i\le n$ with
$v_i\notin L$. The allowed set belongs to $\mathcal U$ because each of
these finitely many exclusions has complement in $\mathcal U$.

Each star contains only finitely many terms $w_n$. Since every $w_n$
has a parent, there must be infinitely many distinct terms. If a
branch lies in $L$ it misses them all. Otherwise choose a word
$v_i$ on that branch outside $L$. For $n\ge i$ any $w_n$ on the
branch must be a strict ancestor of $v_i$, and there are only finitely
many such words. Thus the set of terms has the required intersections.
$\blacksquare$
