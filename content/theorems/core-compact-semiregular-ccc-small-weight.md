---
name: Weight of small semiregular core compact spaces
kind: implication
hypotheses: [core-compact, semiregular, countable-chain-condition, cardinality-at-most-c]
conclusion: weight-at-most-c
status: lean
lean: TopologyByExample.CoreWeight.weight
---
## Statement

A [core compact](../properties/core-compact.md)
[semiregular](../properties/semiregular.md) space $X$ of cardinality at most
$\mathfrak c$ satisfying the [countable chain condition](../properties/countable-chain-condition.md)
has weight at most $\mathfrak c$.

## Proof

For each ordered pair of points $x,y$ admitting disjoint open
neighbourhoods, choose such neighbourhoods $S(x,y),T(x,y)$ respectively.
Let $\mathcal B$ consist of the finite intersections of the $T(x,y)$,
including the empty intersection $X$. Then $|\mathcal B|\le\mathfrak c$.

Fix a regular open set $U$ and $p\in U$. Choose an open neighbourhood
$V$ of $p$ way below $U$, so that every open cover of $U$ has a finite
subfamily covering $V$. For each $y\notin\overline U$, the sets
$S(x,y)$ for $x\in U$ are defined and cover $U$. Finitely many cover
$V$. The intersection of the corresponding $T(x,y)$ is a neighbourhood
of $y$ in $\mathcal B$ disjoint from $V$.

By the countable chain condition, countably many of these neighbourhoods
have union $W$ whose trace on the exterior of $U$ is dense there. Indeed, take a maximal
disjoint family of nonempty open sets in the exterior, each contained
in one of the neighbourhoods, and retain one such neighbourhood per
member. Since $V$ is open and misses $W$,
$$
p\in V\subseteq X\setminus\overline W
\subseteq \operatorname{int}\overline U=U.
$$
There are at most $\mathfrak c^{\aleph_0}=\mathfrak c$ choices of $W$.
The resulting open sets $X\setminus\overline W$ form a base by
semiregularity. $\blacksquare$
