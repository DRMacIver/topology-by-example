---
name: Compact spaces smaller than the continuum are sequentially compact
kind: implication
hypotheses: [compact, cardinality-less-than-c]
conclusion: sequentially-compact
status: lean
lean: TopologyByExample.CompactSplitting.sequential
---
## Statement

Every [compact](../properties/compact.md) space of
[cardinality less than the continuum](../properties/cardinality-less-than-c.md)
is [sequentially compact](../properties/sequentially-compact.md).
No separation axiom is required.

## Proof

Suppose a sequence $(x_n)$ in a compact space $X$ has no convergent
subsequence. We will find at least $2^{\aleph_0}$ points in $X$.

For infinite $A\subseteq\mathbb N$, say a closed set $F$ *carries* $A$
if every open set containing $F$ contains $x_n$ for all but finitely
many $n\in A$. Call $F$ a carrier if it carries some such $A$. Every
carrier is nonempty, though it need not contain any terms of the
sequence. Here is the basic observation. If $F$ carries $A$ and $U$ is
open with $B=\{n\in A:x_n\notin U\}$ infinite, then $F\setminus U$
carries $B$. Indeed, for each open $V$ containing $F\setminus U$, apply
the definition to $V\cup U$.

**Every carrier contains two disjoint carriers.** Suppose $F$ carries $A$
and has no such pair. Then every carrier $G\subseteq F$ must carry $A$.
Otherwise some open $V$ containing $G$ misses infinitely many terms indexed
by $A$, so $F\setminus V$ is a carrier disjoint from $G$.

For each $y\in F$ there is an open neighbourhood $U_y$ of $y$ missed
by infinitely many terms indexed by $A$, since the subsequence indexed by
$A$ does not converge to $y$. Choose finitely many of these neighbourhoods
covering the compact set $F$. Remove them from $F$ one at a time. After
each removal the remainder is still a carrier by the basic observation,
so it still carries $A$ by the preceding paragraph. This would make the
empty set a carrier, a contradiction.

Starting with $X$, split each carrier into two disjoint subcarriers to
build a binary tree. Along every infinite branch the nested nonempty closed
sets have a common point by compactness. Distinct branches give distinct
points because the two children at the first split are disjoint. There
are $2^{\aleph_0}$ branches. $\blacksquare$
