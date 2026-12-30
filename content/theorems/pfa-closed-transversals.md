---
name: Closed sets detecting the absence of convergent subsequences under PFA
kind: general
concerns: {properties: [compact, sequentially-compact]}
status: lean
axioms: [pfa]
lean: TopologyByExample.PfaPseudoradial.conditions_of_no_subsequence
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md). Let $K$ be
[compact](../properties/compact.md), let $g:K\to X$ be continuous, and
suppose $(z_n)$ is a sequence in $K$ for which no subsequence of
$(g(z_n))$ converges to any point of $g[K]$.

There is a nonempty preordered set of conditions $p$ with associated
nonempty closed sets $T_p\subseteq K$ satisfying the following rules.

1. If $q\le p$ then $T_q\subseteq T_p$.
2. Every open set meeting $T_p$ contains $T_q$ for some $q\le p$.
3. For every $x\in g[T_p]$ there is a neighbourhood of $x$ disjoint
   from $g[T_q]$ for some $q\le p$.
4. Every nonempty family of at most $\aleph_1$ conditions directed
   downwards has a lower bound.

## Proof

For each infinite $S\subseteq\mathbb N$ write $C(S)$ for the cluster
points in $K$ of the terms indexed by $S$. This is a nonempty closed
set by compactness. Write $D\subseteq^*S$ if $D\setminus S$ is finite.
Then $C(D)\subseteq C(S)$ for infinite $D\subseteq^*S$.

Call a closed set $T\subseteq K$ a transversal for $S$ if it meets
$C(D)$ for every infinite $D\subseteq^*S$. The whole space is one.
Each transversal contains a minimal one by Zorn’s lemma, since the
intersection of any nonempty chain of transversals still meets each
compact closed set $C(D)$.

Take conditions $p=(S,T)$ with $T$ a minimal transversal for $S$, and
put $T_p=T$. Order them by almost inclusion of the index sets and
inclusion of the transversals. Whenever $D\subseteq^*S$ is infinite,
$T\cap C(D)$ is a transversal for $D$, so we may take a stronger
condition with index set $D$ and transversal inside $T\cap C(D)$.

If an open set $U$ meets $T$, minimality shows $T\setminus U$ fails to
meet some $C(D)$ for infinite $D\subseteq^*S$. The preceding refinement
therefore puts the new transversal inside $U$. For $x\in g[T]$, the
subsequence of images indexed by $S$ fails to converge to $x$. Take a
neighbourhood of $x$ open in $X$ and missed by the images on some
infinite $D\subseteq S$. Its inverse image misses $C(D)$, giving the
third rule.

Finally consider a family as in the fourth rule. Its index sets have
infinite finite intersections by directedness. The Proper Forcing
Axiom implies Martin’s axiom at $\aleph_1$, giving an
[infinite pseudointersection](ma-aleph-one-pseudointersection.md) $S$.
For each infinite $D\subseteq^*S$, all the transversals meet $C(D)$.
They are directed downwards, so their intersection meets $C(D)$ by
compactness. A minimal transversal for $S$ inside that intersection
provides the required lower bound. $\blacksquare$
