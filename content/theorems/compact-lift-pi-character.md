---
name: Lifting a countable local π-base from a compact set
kind: general
concerns: {properties: [r1, compact, countable-pi-character]}
status: lean
lean: TopologyByExample.CountablePiCharacter.of_compact_subset
---
## Statement

Let $K$ be a compact subset of an [$R_1$ space](../properties/r1.md)
$X$ and let $x\in K$. Suppose $K$ has countable character in $X$,
so there are countably many open neighbourhoods $U_n$ of $K$ such that
each neighbourhood of $K$ contains one of them. If $K$ has
[countable $\pi$-character](../properties/countable-pi-character.md),
then $x$ has a countable local $\pi$-base in $X$.

## Proof

Choose a countable local $\pi$-base $\mathcal B$ at $x$ in $K$.
For each $B\in\mathcal B$, choose $b\in B$ and an open neighbourhood
$V_B$ of $b$ in $X$ with $\overline{V_B}\cap K\subseteq B$.
Indeed $b$ is topologically distinguishable from every point of
$K\setminus B$, as witnessed by an open set of $X$ cutting out $B$.
Use $R_1$ to separate $b$ from each such point by disjoint open sets.
A finite subcover of $K\setminus B$ gives the required neighbourhood
of $b$ by intersecting the finitely many neighbourhoods on that side.

The sets $V_B\cap U_n$ are nonempty and open. Given an open
neighbourhood $H$ of $x$ in $X$, take $B\subseteq H\cap K$. Now
$H\cup(X\setminus\overline{V_B})$ contains $K$, so it contains some
$U_n$. Hence $V_B\cap U_n\subseteq H$. $\blacksquare$
