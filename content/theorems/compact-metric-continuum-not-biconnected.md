---
name: Nondegenerate compact metric continua are not biconnected
kind: general
status: lean
lean: TopologyByExample.not_biconnected_of_compact_metric
concerns:
  properties: [compact, connected, metrizable, biconnected]
---
## Statement

A compact connected metric space with at least two points is not [biconnected](../properties/biconnected.md).

## Proof

Let $X$ be a compact connected metric space with distinct points $x$ and $y$, and put $r = d(x, y) / 4 > 0$. By the triangle inequality, the closed balls $\overline{B}(x, r)$ and $\overline{B}(y, r)$ are disjoint.

Let $U = X \setminus \overline{B}(x, r)$. Then $U$ is open, contains $y$, and does not contain $x$. By the [boundary bumping lemma](sierpinski-theorem.md) applied to $D = X$ and $U$, the connected component $A$ of $x$ in $X \setminus U = \overline{B}(x, r)$ meets $\overline{U}$. Because the open ball $B(x, r)$ is disjoint from $U$, it is also disjoint from $\overline{U}$; hence $A$ contains a point outside $B(x, r)$, which differs from $x$ since $r > 0$.

Exchanging the roles of $x$ and $y$ produces a connected subset $B$ of $\overline{B}(y, r)$ with at least two points. Then $A$ and $B$ are disjoint connected subsets of $X$ each having at least two points, so $X$ is not biconnected by the [disjoint-subset criterion for biconnectedness](disjoint-connected-subsets-of-biconnected.md). $\blacksquare$
