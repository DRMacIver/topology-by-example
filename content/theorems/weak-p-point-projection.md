---
name: Projecting weak P-points onto all ultrafilters
kind: general
concerns:
  properties: []
  spaces: [stone-cech-remainder]
status: lean
lean: TopologyByExample.Watson.weak_projection
---
## Statement

Every ultrafilter $v$ on $\mathbb N$ is $g_*p$ for some weak $P$-point
$p$ of the [remainder](../spaces/stone-cech-remainder/index.md)
and some $g:\mathbb N\to\mathbb N$. Here $A\in g_*p$ means
$g^{-1}(A)\in p$. On any discrete set $X$ a weak $P$-point of the remainder is
a free ultrafilter $p$ such that for each countable family of
other free ultrafilters some member of $p$ belongs to none of
them. A free ultrafilter contains every cofinite set.

## Proof

Take countably many rows, each a copy of the set of pairs $(k,H)$
where $k$ is a natural number and $H$ assigns to each binary string
of length $k$ a set of strings of that length. Start with the filter
of sets cofinite in each row of some member of $v$. For binary
sequences $a,b$ and a natural number $m$ use the sets of triples
$(r,k,H)$ such that $r\le k$ and $H(b|_k)$ contains $a|_k$ and has
size at most $m$. Here $r$ is the row and the restrictions are
initial segments.

In each column $b$, any $m+1$ distinct indices $a$ at degree $m$
give finite intersection. Once the prefixes are distinct they cannot
all occur, and at each smaller level there are finitely many possible
rows and assignments. Conversely finitely many columns, with at most
the prescribed number of indices in each, can be realised at every
large level in each fixed row by prescribing the values of $H$ at
distinct column prefixes. Thus every such pattern meets every
initial filter member.

List all decreasing sequences of subsets of this countable set in
$\mathfrak c$ steps. Maintain the last intersection condition for
columns still available. If a term $U_n$ misses the intersection of
a filter member and a pattern, adjoin that pattern and discard its
columns. The enlarged filter then contains the complement of $U_n$.
Otherwise adjoin all $U_n$ and discard one column $b$. For each $a$
adjoin the union over $m\ge1$ of $U_m$ intersected with its set in
column $b$ at degree $m$. For $s\ge1$ distinct indices the intersection
contains the corresponding pattern at degree $s$ intersected with $U_s$.
Outside $U_s$ it is finite by the excess bound at degree $s-1$.
Patterns on remaining columns can still be imposed in both cases.
Take unions of filters at limits. Finitely many columns are lost
per step, so a column remains available at every step.

Extend the resulting proper filter to an ultrafilter. The initial filter
contains every cofinite set and the inverse image of each member of $v$
under the row projection. Thus the extension is free and projects to $v$.
The whole set avoids the empty family. List a nonempty countable family
of other free ultrafilters as $q_0,q_1,\ldots$, allowing repetitions.
Choose members $D_n$
of the extension outside $q_n$. Apply the construction to
$U_m=\bigcap_{n<m}D_n$. The exclusion case is impossible.
If each of the adjoined sets belonged to a listed ultrafilter,
uncountability of the binary sequences would give a $q_n$ receiving
infinitely many indices. Take sets from $n+1$ of those indices. Their
intersection is contained in $D_n$ modulo a finite set, a contradiction.
Thus the extension is a weak $P$-point. Identify the ground set with
$\mathbb N$ and project to the row index. $\blacksquare$
