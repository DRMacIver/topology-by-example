---
name: 'Compactness and sequences in a dense set of isolated points'
kind: general
concerns:
  properties: [compact-open-homeo-group, t2, compact]
status: lean
lean: TopologyByExample.IsolatedSequences.compact_open_iff
---
## Statement

Let $D$ be a dense set of isolated points of a Hausdorff space $X$.
Suppose every infinite subset of $D$ contains a sequence of distinct
points converging in $X$. Then the
[compact-open topology on the homeomorphism group](../properties/compact-open-homeo-group.md)
makes it a topological group if and only if $X$ is compact.

## Proof

*Compactness suffices.* This holds in every
[compact Hausdorff space](compact-t2-implies-compact-open-homeo-group.md).

*Inversion in the noncompact case.* Suppose $X$ is noncompact.
Choose a sequence of distinct points of $D$ converging to $p$.
Here $D$ is infinite, since no compact subset of $X$ contains
the dense set $D$. Some neighbourhood of $p$ misses infinitely
many points of $D$. Otherwise $D\cup\{p\}$ would be compact by
covering $p$ first. The omitted points give a second sequence
with a limit $q\ne p$.

Choose disjoint open neighbourhoods of the limits. For at least
one of them, say $U$ about $p$, the set $D\setminus U$ is contained
in no compact set. Otherwise two compact sets together would
contain $D$. Discard initial terms to obtain a sequence
$a_n\to p$ in $D\cap U$.

Index a net by pairs $(N,K)$ with $N\in\mathbb N$ and $K$ compact
in $X$, ordered by increasing $N$ and inclusion of $K$. For each pair,
$D\setminus(U\cup K)$ is infinite since a finite set could be
adjoined to $K$. Choose a sequence $(b_n)$ of distinct points there
converging in $X$. Define a bijection $h_{N,K}$ by
$$
 a_n\longmapsto a_{n+1}\quad(n\ge N),\qquad
 b_0\longmapsto a_N,\qquad b_{n+1}\longmapsto b_n,
$$
fixing everything else. In both directions the two sequences keep
their respective limits, giving [continuity](isolated-sequences-continuity.md).

For a compact $C$ inside an open $V$, eventually $K\supseteq C$,
so the $b_n$ miss $C$. If $p\in V$, sufficiently late $a_n$ all
belong to $V$. Otherwise sufficiently late $a_n$ all miss $C$,
since $C$ is closed. In either case $h_{N,K}[C]\subseteq V$
eventually. The homeomorphisms therefore converge to the identity.
Their inverses never send the compact set $\{p\}\cup\{a_n:n\in\mathbb N\}$
into $U$, since $a_N$ goes to $b_0$. This disproves continuity of
inversion. $\blacksquare$
