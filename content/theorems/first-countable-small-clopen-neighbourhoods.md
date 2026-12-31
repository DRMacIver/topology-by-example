---
name: Clopen neighbourhoods of size at most the continuum
kind: general
concerns: {properties: [first-countable, t2, connected, cardinality-at-most-c]}
status: lean
lean: TopologyByExample.ChartDiagonal.small_clopen
---
## Statement

Let $X$ be [first countable](../properties/first-countable.md) and
[Hausdorff](../properties/t2.md). Suppose each point has a neighbourhood
of [cardinality at most the continuum](../properties/cardinality-at-most-c.md).
Then each point has a clopen neighbourhood of cardinality at most the
continuum.

## Proof

Fix $x\in X$ and choose a neighbourhood $V_y$ of size at most
$\mathfrak c$ for each $y\in X$. For each countable ordinal $i$ put
$$
A_i=\{x\}\cup\bigcup_{j<i}F_j,\qquad
F_i=\bigcup_{y\in\overline{A_i}}V_y.
$$
Inductively $|A_i|\le\mathfrak c$. Each point of $\overline{A_i}$ is a
limit of a sequence in $A_i$, and different limits require different
sequences by Hausdorffness. Thus
$|\overline{A_i}|\le\mathfrak c^{\aleph_0}=\mathfrak c$ and
$|F_i|\le\mathfrak c\cdot\mathfrak c=\mathfrak c$.

The union $U=\bigcup_{i<\omega_1}F_i$ contains $x$ and has cardinality
at most $\mathfrak c$, since $\aleph_1\le\mathfrak c$. For $y\in F_i$
we have $V_y\subseteq F_{i+1}$, so $U$ is open. For any $y\in\overline U$
take a sequence in $U$ tending to $y$. All its terms belong to $A_i$
for some countable ordinal $i$, since their countably many indices
have a countable strict upper bound. Thus $y\in\overline{A_i}$, giving
$y\in V_y\subseteq U$. This proves that $U$ is closed. $\blacksquare$
