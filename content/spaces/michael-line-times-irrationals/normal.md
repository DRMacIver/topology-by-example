---
value: false
status: lean
lean: TopologyByExample.MichaelLineTimesIrrationals.not_normalSpace
references:
  - {source: engelking, locator: "Example 5.1.32, pp. 309–310"}
---
Let $e$ be the map of [the Engel series result](results/engel-series.md), and
consider the sets
$$A = \{(q, f) : q \in \mathbb{Q}\}, \qquad B = \{(e(f), f) : f \in \mathbb{N}^{\mathbb{N}}\}.$$

*$A$ is closed:* it is $\mathbb{Q} \times \mathbb{N}^{\mathbb{N}}$, and
[$\mathbb{Q}$ is closed in $M$](../michael-line/results/rationals-closed-not-g-delta.md).

*$B$ is closed.* Let $(x, f) \notin B$, so $x \ne e(f)$. Choose disjoint
Euclidean open sets $I \ni x$ and $J \ni e(f)$. The set $I$ is open in $M$, and
$e^{-1}(J)$ is open since $e$ is continuous, so $I \times e^{-1}(J)$ is a
neighbourhood of $(x, f)$; it misses $B$, since $(e(g), g)$ in it would give
$e(g) \in I \cap J$.

*$A$ and $B$ are disjoint*, since every value of $e$ is irrational.

Suppose that $U \supseteq A$ and $V \supseteq B$ are disjoint open sets. Then
$U$ contains every $(q, f)$ with $q$ rational, so by
[the Baire category lemma](results/baire-category-lemma.md) (with $n = 0$) the
set of $f$ with $(e(f), f) \notin \overline{U}$ is meagre. The space
$\mathbb{N}^{\mathbb{N}}$ is nonempty and completely metrizable, hence a Baire
space (by [completely metrizable spaces are Baire spaces](../../theorems/completely-metrizable-implies-baire.md)),
hence not meagre in itself (by
[nonempty Baire spaces are of second category](../../theorems/baire-nonempty-implies-second-category.md)).
So there is $f$ with $(e(f), f) \in \overline{U}$. But $(e(f), f) \in B \subseteq V$,
and $V$ is an open set disjoint from $U$, hence from $\overline{U}$. This
contradiction shows that $A$ and $B$ have no disjoint neighbourhoods.
$\blacksquare$
